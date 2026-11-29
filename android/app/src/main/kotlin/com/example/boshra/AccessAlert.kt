package com.example.boshra

import android.content.Context
import android.hardware.camera2.CameraCharacteristics
import android.hardware.camera2.CameraManager
import android.media.AudioAttributes
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.os.VibrationEffect
import android.os.Vibrator
import android.os.VibratorManager

/**
 * OPTIONAL alert for people who cannot (or prefer not to) rely on sound: a distinct vibration
 * pattern and/or a camera-flash pattern for each prayer. Nothing happens unless the USER turned it
 * on in the app (flutter.access_vibrate / flutter.access_flash); the app never guesses or detects
 * a disability.
 *
 * Safety: the flash never pulses faster than 2 per second (well under the 3 Hz photosensitivity
 * limit), runs for a limited time (default 20 s) and always ends with the torch OFF.
 */
object AccessAlert {
    private const val FILE = "FlutterSharedPreferences"
    private val main = Handler(Looper.getMainLooper())

    @Volatile private var running = false
    private var stopRunnable: Runnable? = null
    private var torchId: String? = null

    /** On-durations (ms) of the pulses of one cycle, per prayer: Fajr, Dhuhr, Asr, Maghrib, Isha. */
    private val patterns = arrayOf(
        longArrayOf(900),                 // Fajr    : one long
        longArrayOf(300, 300),            // Dhuhr   : two short
        longArrayOf(300, 300, 300),       // Asr     : three short
        longArrayOf(300, 900),            // Maghrib : short + long
        longArrayOf(300, 300, 300, 300),  // Isha    : four short
    )
    private const val GAP = 300L          // between pulses (≥ 300 ms ⇒ max ~1.7 Hz)
    private const val CYCLE_PAUSE = 1800L // between cycles

    fun run(ctx: Context, prayer: Int, force: Boolean = false) {
        if (prayer !in 0..4) return
        val sp = ctx.getSharedPreferences(FILE, Context.MODE_PRIVATE)
        val vib = force || sp.getBoolean("flutter.access_vibrate", false)
        val flash = force || sp.getBoolean("flutter.access_flash", false)
        if (!vib && !flash) return
        val seconds = if (force) 8L else sp.getLong("flutter.access_seconds", 20L).coerceIn(5L, 60L)
        stop(ctx)
        running = true
        val p = patterns[prayer]
        try {
            if (vib) startVibration(ctx, p)
            if (flash) startFlash(ctx, p)
        } catch (e: Exception) {
            NativeDiag.event(ctx, "access_error", e.javaClass.simpleName)
        }
        val r = Runnable { stop(ctx) }
        stopRunnable = r
        main.postDelayed(r, seconds * 1000)
    }

    @Synchronized
    fun stop(ctx: Context) {
        running = false
        stopRunnable?.let { main.removeCallbacks(it) }
        stopRunnable = null
        try { vibrator(ctx)?.cancel() } catch (_: Exception) {}
        setTorch(ctx, false)
    }

    // ------------------------------------------------------------------ vibration
    private fun vibrator(ctx: Context): Vibrator? =
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            (ctx.getSystemService(Context.VIBRATOR_MANAGER_SERVICE) as? VibratorManager)?.defaultVibrator
        } else {
            @Suppress("DEPRECATION")
            ctx.getSystemService(Context.VIBRATOR_SERVICE) as? Vibrator
        }

    private fun startVibration(ctx: Context, pulses: LongArray) {
        val v = vibrator(ctx) ?: return
        if (!v.hasVibrator()) return
        // waveform: [wait, on, gap, on, gap, … , cyclePause] repeated from index 0
        val t = ArrayList<Long>()
        t.add(0L)
        pulses.forEachIndexed { i, on ->
            t.add(on)
            t.add(if (i == pulses.lastIndex) CYCLE_PAUSE else GAP)
        }
        val arr = t.toLongArray()
        val attrs = AudioAttributes.Builder().setUsage(AudioAttributes.USAGE_ALARM).build()
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            @Suppress("DEPRECATION")
            v.vibrate(VibrationEffect.createWaveform(arr, 0), attrs)
        } else {
            @Suppress("DEPRECATION")
            v.vibrate(arr, 0)
        }
    }

    // ---------------------------------------------------------------------- flash
    private fun findTorch(ctx: Context): String? {
        torchId?.let { return it }
        return try {
            val cm = ctx.getSystemService(Context.CAMERA_SERVICE) as CameraManager
            cm.cameraIdList.firstOrNull {
                val c = cm.getCameraCharacteristics(it)
                c.get(CameraCharacteristics.FLASH_INFO_AVAILABLE) == true &&
                    c.get(CameraCharacteristics.LENS_FACING) == CameraCharacteristics.LENS_FACING_BACK
            }.also { torchId = it }
        } catch (_: Exception) {
            null
        }
    }

    private fun setTorch(ctx: Context, on: Boolean) {
        try {
            val id = findTorch(ctx) ?: return
            (ctx.getSystemService(Context.CAMERA_SERVICE) as CameraManager).setTorchMode(id, on)
        } catch (_: Exception) {
        }
    }

    private fun startFlash(ctx: Context, pulses: LongArray) {
        if (findTorch(ctx) == null) return
        // schedule one full cycle, then re-schedule while running
        fun cycle() {
            if (!running) return
            var at = 0L
            for (on in pulses) {
                main.postDelayed({ if (running) setTorch(ctx, true) }, at)
                at += on
                main.postDelayed({ setTorch(ctx, false) }, at)
                at += GAP
            }
            main.postDelayed({ cycle() }, at - GAP + CYCLE_PAUSE)
        }
        cycle()
    }
}
