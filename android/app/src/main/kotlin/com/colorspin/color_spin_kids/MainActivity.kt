package com.colorspin.color_spin_kids

import android.app.Activity
import android.content.ContentValues
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.ImageDecoder
import android.graphics.Paint
import android.graphics.RectF
import android.net.Uri
import android.os.Build
import android.os.Environment
import android.provider.MediaStore
import android.provider.OpenableColumns
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.io.FileOutputStream

class MainActivity : FlutterActivity() {
    private val channelName = "com.colorspin/gallery"
    private val soundChannelName = "com.colorspin/sound"
    private val pickSketchRequestCode = 4401
    private var pendingSketchResult: MethodChannel.Result? = null
    private var fushSoundPlayer: FushSoundPlayer? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        fushSoundPlayer = FushSoundPlayer(this)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, soundChannelName)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "playFush" -> {
                        fushSoundPlayer?.playFush()
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "saveArtwork" -> {
                        val bytes = call.argument<ByteArray>("bytes")
                        val title = call.argument<String>("title") ?: "Painting"
                        if (bytes == null) {
                            result.error("INVALID_ARGS", "Missing PNG bytes", null)
                            return@setMethodCallHandler
                        }
                        try {
                            val savedPath = saveArtworkInternal(bytes, title)
                            result.success(savedPath)
                        } catch (e: Exception) {
                            result.error("SAVE_FAILED", e.message, null)
                        }
                    }

                    "listArtworks" -> {
                        try {
                            result.success(listLocalArtworks())
                        } catch (e: Exception) {
                            result.error("LIST_FAILED", e.message, null)
                        }
                    }

                    "deleteArtwork" -> {
                        val path = call.argument<String>("path")
                        if (path.isNullOrEmpty()) {
                            result.success(false)
                            return@setMethodCallHandler
                        }
                        val dir = artworksDir().canonicalPath
                        val target = File(path)
                        val deleted = target.canonicalPath.startsWith(dir) && target.delete()
                        result.success(deleted)
                    }

                    "pickSketch" -> {
                        if (pendingSketchResult != null) {
                            result.error("BUSY", "Picker already open", null)
                            return@setMethodCallHandler
                        }
                        pendingSketchResult = result
                        val intent = Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
                            addCategory(Intent.CATEGORY_OPENABLE)
                            type = "image/*"
                        }
                        startActivityForResult(intent, pickSketchRequestCode)
                    }

                    "listSketches" -> {
                        try {
                            result.success(listLocalSketches())
                        } catch (e: Exception) {
                            result.error("LIST_SKETCHES_FAILED", e.message, null)
                        }
                    }

                    "deleteSketch" -> {
                        val path = call.argument<String>("path")
                        if (path.isNullOrEmpty()) {
                            result.success(false)
                            return@setMethodCallHandler
                        }
                        val dir = sketchesDir().canonicalPath
                        val target = File(path)
                        val deleted = target.canonicalPath.startsWith(dir) && target.delete()
                        result.success(deleted)
                    }

                    else -> result.notImplemented()
                }
            }
    }

    override fun onDestroy() {
        fushSoundPlayer?.release()
        fushSoundPlayer = null
        super.onDestroy()
    }

    @Deprecated("Deprecated in Java")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode == pickSketchRequestCode) {
            val callback = pendingSketchResult
            pendingSketchResult = null
            if (callback == null) return

            if (resultCode != Activity.RESULT_OK || data?.data == null) {
                callback.success(null)
                return
            }

            val uri = data.data!!
            try {
                val imported = importSketchUri(uri)
                callback.success(imported)
            } catch (e: Exception) {
                callback.error("IMPORT_FAILED", e.message, null)
            }
        }
    }

    private fun artworksDir(): File {
        val dir = File(filesDir, "artworks")
        if (!dir.exists()) dir.mkdirs()
        return dir
    }

    private fun sketchesDir(): File {
        val dir = File(filesDir, "sketches")
        if (!dir.exists()) dir.mkdirs()
        return dir
    }

    private fun importSketchUri(uri: Uri): Map<String, Any> {
        val decoded: Bitmap = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            val source = ImageDecoder.createSource(contentResolver, uri)
            ImageDecoder.decodeBitmap(source) { decoder, info, _ ->
                decoder.allocator = ImageDecoder.ALLOCATOR_SOFTWARE
                val maxDim = maxOf(info.size.width, info.size.height)
                if (maxDim > 1024) {
                    val ratio = 1024f / maxDim.toFloat()
                    decoder.setTargetSize(
                        (info.size.width * ratio).toInt().coerceAtLeast(1),
                        (info.size.height * ratio).toInt().coerceAtLeast(1)
                    )
                }
            }
        } else {
            contentResolver.openInputStream(uri)?.use { stream ->
                BitmapFactory.decodeStream(stream)
            } ?: throw IllegalStateException("Could not open image")
        }

        // Aspect-fit onto a clean 768x768 white square canvas for crisp flood-filling
        val targetSide = 768
        val square = Bitmap.createBitmap(targetSide, targetSide, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(square)
        canvas.drawColor(Color.WHITE)

        val pad = 16f
        val avail = targetSide - pad * 2f
        val scale = minOf(avail / decoded.width.toFloat(), avail / decoded.height.toFloat())
        val drawW = decoded.width * scale
        val drawH = decoded.height * scale
        val left = (targetSide - drawW) / 2f
        val top = (targetSide - drawH) / 2f
        val paint = Paint(Paint.ANTI_ALIAS_FLAG or Paint.FILTER_BITMAP_FLAG)
        canvas.drawBitmap(decoded, null, RectF(left, top, left + drawW, top + drawH), paint)
        decoded.recycle()

        val rawName = queryDisplayName(uri)
            ?.substringBeforeLast('.')
            ?.replace(Regex("[^A-Za-z0-9_ -]"), "")
            ?.trim()
            ?.take(24)
            ?.ifEmpty { "My Sketch" }
            ?: "My Sketch"

        val timestamp = System.currentTimeMillis()
        val fileName = "${rawName.replace(" ", "_")}_$timestamp.png"
        val outFile = File(sketchesDir(), fileName)
        FileOutputStream(outFile).use { out ->
            square.compress(Bitmap.CompressFormat.PNG, 100, out)
        }
        square.recycle()

        return mapOf(
            "id" to "sketch_$timestamp",
            "path" to outFile.absolutePath,
            "title" to rawName,
            "timestampMs" to timestamp
        )
    }

    private fun queryDisplayName(uri: Uri): String? {
        return try {
            contentResolver.query(uri, arrayOf(OpenableColumns.DISPLAY_NAME), null, null, null)?.use { c ->
                if (c.moveToFirst()) c.getString(0) else null
            }
        } catch (_: Exception) {
            null
        }
    }

    private fun listLocalSketches(): List<Map<String, Any>> {
        val files = sketchesDir().listFiles { file ->
            file.isFile && file.name.endsWith(".png", ignoreCase = true)
        } ?: return emptyList()

        return files
            .sortedByDescending { it.lastModified() }
            .map { file ->
                val rawTitle = file.nameWithoutExtension
                    .replace(Regex("_\\d+$"), "")
                    .replace("_", " ")
                    .ifEmpty { "My Sketch" }
                mapOf(
                    "id" to "sketch_${file.nameWithoutExtension}",
                    "path" to file.absolutePath,
                    "title" to rawTitle,
                    "timestampMs" to file.lastModified()
                )
            }
    }

    private fun saveArtworkInternal(bytes: ByteArray, title: String): String {
        val safeTitle = title.replace(Regex("[^A-Za-z0-9_ -]"), "").trim().ifEmpty { "Painting" }
        val timestamp = System.currentTimeMillis()
        val fileName = "${safeTitle.replace(" ", "_")}_$timestamp.png"

        val localFile = File(artworksDir(), fileName)
        FileOutputStream(localFile).use { it.write(bytes) }

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            try {
                val values = ContentValues().apply {
                    put(MediaStore.Images.Media.DISPLAY_NAME, fileName)
                    put(MediaStore.Images.Media.MIME_TYPE, "image/png")
                    put(
                        MediaStore.Images.Media.RELATIVE_PATH,
                        "${Environment.DIRECTORY_PICTURES}/ColorSpinKids"
                    )
                    put(MediaStore.Images.Media.IS_PENDING, 1)
                }
                val uri = contentResolver.insert(
                    MediaStore.Images.Media.EXTERNAL_CONTENT_URI,
                    values
                )
                if (uri != null) {
                    contentResolver.openOutputStream(uri)?.use { out ->
                        out.write(bytes)
                    }
                    values.clear()
                    values.put(MediaStore.Images.Media.IS_PENDING, 0)
                    contentResolver.update(uri, values, null, null)
                }
            } catch (_: Exception) {
                // Keep local gallery save even if external MediaStore insert fails
            }
        }

        return localFile.absolutePath
    }

    private fun listLocalArtworks(): List<Map<String, Any>> {
        val files = artworksDir().listFiles { file ->
            file.isFile && file.name.endsWith(".png", ignoreCase = true)
        } ?: return emptyList()

        return files
            .sortedByDescending { it.lastModified() }
            .map { file ->
                val rawTitle = file.nameWithoutExtension
                    .replace(Regex("_\\d+$"), "")
                    .replace("_", " ")
                    .ifEmpty { "My Painting" }
                mapOf(
                    "path" to file.absolutePath,
                    "title" to rawTitle,
                    "timestampMs" to file.lastModified()
                )
            }
    }
}
