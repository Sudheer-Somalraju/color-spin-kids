package com.colorspin.color_spin_kids

import android.content.ContentValues
import android.os.Build
import android.os.Environment
import android.provider.MediaStore
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.io.FileOutputStream

class MainActivity : FlutterActivity() {
    private val channelName = "com.colorspin/gallery"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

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

                    else -> result.notImplemented()
                }
            }
    }

    private fun artworksDir(): File {
        val dir = File(filesDir, "artworks")
        if (!dir.exists()) {
            dir.mkdirs()
        }
        return dir
    }

    private fun saveArtworkInternal(bytes: ByteArray, title: String): String {
        val safeTitle = title.replace(Regex("[^A-Za-z0-9_ -]"), "").trim().ifEmpty { "Painting" }
        val timestamp = System.currentTimeMillis()
        val fileName = "${safeTitle.replace(" ", "_")}_$timestamp.png"

        // 1. Always save a copy in app-private local gallery directory (no permissions needed)
        val localFile = File(artworksDir(), fileName)
        FileOutputStream(localFile).use { it.write(bytes) }

        // 2. Also export to the phone's Photos/Gallery (Pictures/ColorSpinKids) on Android 10+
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
