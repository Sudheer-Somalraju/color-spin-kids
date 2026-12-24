package com.colorspin.color_spin_kids

import android.content.Context
import android.media.AudioAttributes
import android.media.SoundPool
import java.io.ByteArrayOutputStream
import java.io.File
import java.io.FileOutputStream
import java.util.Random
import kotlin.math.PI
import kotlin.math.cos
import kotlin.math.exp
import kotlin.math.sin
import kotlin.math.tanh

/**
 * Low-latency synthesized "fush!" paint-splash sound effect backed by Android SoundPool.
 */
class FushSoundPlayer(context: Context) {
    private val soundPool: SoundPool
    private var fushSoundId: Int = 0
    private var isLoaded: Boolean = false
    private val random = Random()

    init {
        val attrs = AudioAttributes.Builder()
            .setUsage(AudioAttributes.USAGE_GAME)
            .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
            .build()

        soundPool = SoundPool.Builder()
            .setMaxStreams(6)
            .setAudioAttributes(attrs)
            .build()

        soundPool.setOnLoadCompleteListener { _, sampleId, status ->
            if (status == 0 && sampleId == fushSoundId) {
                isLoaded = true
            }
        }

        val wavFile = File(context.cacheDir, "fush_splash_v1.wav")
        if (!wavFile.exists()) {
            writeFushWav(wavFile)
        }
        fushSoundId = soundPool.load(wavFile.absolutePath, 1)
    }

    fun playFush() {
        if (!isLoaded || fushSoundId == 0) return
        // Gentle pitch variation makes rapid color picking feel playful and organic
        val rate = 0.96f + random.nextFloat() * 0.09f
        soundPool.play(fushSoundId, 0.88f, 0.88f, 1, 0, rate)
    }

    fun release() {
        soundPool.release()
    }

    /**
     * Synthesizes a 230ms playful "fush-splish!" paint sound as a 16-bit 44.1kHz mono WAV.
     */
    private fun writeFushWav(targetFile: File) {
        val sampleRate = 44100
        val durationSec = 0.23
        val numSamples = (sampleRate * durationSec).toInt()
        val pcm = ShortArray(numSamples)

        val rng = Random(4217L)
        // Simple state-variable bandpass filter state for smooth sweeping "fush!" whoosh
        var low = 0.0
        var band = 0.0
        var phase = 0.0

        for (i in 0 until numSamples) {
            val t = i.toDouble() / sampleRate
            val u = t / durationSec // 0..1

            // Envelope: crisp 14ms rise, smooth airy decay
            val attack = if (t < 0.014) (t / 0.014) else 1.0
            val decay = exp(-t * 14.5) * (1.0 - u * u)
            val env = (attack * decay).coerceAtLeast(0.0)

            // Sweeping bandpass frequency: rises 750Hz -> 2750Hz ("f-shh!"), then softens to 900Hz
            val freq = if (u < 0.26) {
                750.0 + (u / 0.26) * 2000.0
            } else {
                2750.0 - ((u - 0.26) / 0.74) * 1850.0
            }
            val f = (2.0 * sin(PI * freq / sampleRate)).coerceIn(0.01, 0.75)
            val q = 0.58 // warm, airy bandwidth

            val noise = rng.nextDouble() * 2.0 - 1.0
            low += f * band
            val high = noise - low - q * band
            band += f * high

            val whoosh = band * env * 1.45

            // Playful liquid paint-drop blip in the first 75ms
            val dropEnv = if (t < 0.078) {
                val du = t / 0.078
                sin(PI * du) * exp(-t * 22.0)
            } else {
                0.0
            }
            val dropFreq = 340.0 + (t / 0.078).coerceAtMost(1.0) * 520.0
            phase += 2.0 * PI * dropFreq / sampleRate
            val drop = sin(phase) * dropEnv * 0.34

            val mixed = tanh((whoosh + drop) * 1.1) * 0.85
            pcm[i] = (mixed * 32767.0).toInt().coerceIn(-32767, 32767).toShort()
        }

        val dataSize = numSamples * 2
        val out = ByteArrayOutputStream(44 + dataSize)

        fun writeAscii(s: String) = out.write(s.toByteArray(Charsets.US_ASCII))
        fun writeIntLE(v: Int) {
            out.write(v and 0xFF)
            out.write((v shr 8) and 0xFF)
            out.write((v shr 16) and 0xFF)
            out.write((v shr 24) and 0xFF)
        }
        fun writeShortLE(v: Int) {
            out.write(v and 0xFF)
            out.write((v shr 8) and 0xFF)
        }

        writeAscii("RIFF")
        writeIntLE(36 + dataSize)
        writeAscii("WAVE")
        writeAscii("fmt ")
        writeIntLE(16) // PCM chunk size
        writeShortLE(1) // PCM format
        writeShortLE(1) // mono
        writeIntLE(sampleRate)
        writeIntLE(sampleRate * 2) // byte rate
        writeShortLE(2) // block align
        writeShortLE(16) // bits per sample
        writeAscii("data")
        writeIntLE(dataSize)

        for (sample in pcm) {
            writeShortLE(sample.toInt())
        }

        FileOutputStream(targetFile).use { it.write(out.toByteArray()) }
    }
}
