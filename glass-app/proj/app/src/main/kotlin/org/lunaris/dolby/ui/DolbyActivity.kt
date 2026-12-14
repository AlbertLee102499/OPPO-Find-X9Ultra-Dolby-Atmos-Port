package org.lunaris.dolby.ui

import android.media.AudioDeviceCallback
import android.media.AudioDeviceInfo
import android.media.AudioManager
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.activity.viewModels
import androidx.lifecycle.DefaultLifecycleObserver
import androidx.lifecycle.LifecycleOwner
import org.lunaris.dolby.DolbyConstants
import org.lunaris.dolby.glass.DolbyRoot
import org.lunaris.dolby.service.DolbyEffectService
import org.lunaris.dolby.ui.viewmodel.DolbyViewModel
import org.lunaris.dolby.ui.viewmodel.EqualizerViewModel

/**
 * 杜比 App 的入口，替换原来的同名 Activity（类名不能变：清单、设置入口、通知都指向它）。
 * 生命周期里做的事和原版一样：确保音效服务在跑、监听音频设备切换刷新扬声器状态、回到前台重新读设置。
 */
class DolbyActivity : ComponentActivity() {
    private val dolbyViewModel: DolbyViewModel by viewModels()
    private val equalizerViewModel: EqualizerViewModel by viewModels()
    private val audioManager by lazy { getSystemService(AudioManager::class.java) }
    private val handler = Handler(Looper.getMainLooper())
    private var active = false
    private var callbackRegistered = false

    private val deviceCallback = object : AudioDeviceCallback() {
        override fun onAudioDevicesAdded(added: Array<out AudioDeviceInfo>?) {
            if (active) handler.post { dolbyViewModel.updateSpeakerState() }
        }
        override fun onAudioDevicesRemoved(removed: Array<out AudioDeviceInfo>?) {
            if (active) handler.post { dolbyViewModel.updateSpeakerState() }
        }
    }

    private val lifecycleObserver = object : DefaultLifecycleObserver {
        override fun onStart(owner: LifecycleOwner) {
            active = true
            registerAudioCallback()
            dolbyViewModel.loadSettings()
        }
        override fun onResume(owner: LifecycleOwner) {
            dolbyViewModel.updateSpeakerState()
        }
        override fun onStop(owner: LifecycleOwner) {
            active = false
            if (!isChangingConfigurations) unregisterAudioCallback()
        }
        override fun onDestroy(owner: LifecycleOwner) {
            unregisterAudioCallback()
            handler.removeCallbacksAndMessages(null)
            lifecycle.removeObserver(this)
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        enableEdgeToEdge()
        super.onCreate(savedInstanceState)
        DolbyConstants.dlog(TAG, "Activity onCreate")
        DolbyEffectService.Companion.ensureRunning(this, "activity-create", false)
        lifecycle.addObserver(lifecycleObserver)
        setContent { DolbyRoot(dolbyViewModel, equalizerViewModel) }
    }

    private fun registerAudioCallback() {
        if (callbackRegistered) return
        try {
            audioManager?.registerAudioDeviceCallback(deviceCallback, handler)
            callbackRegistered = true
        } catch (e: Exception) {
            DolbyConstants.dlog(TAG, "registerAudioDeviceCallback failed: ${e.message}")
        }
    }

    private fun unregisterAudioCallback() {
        if (!callbackRegistered) return
        try {
            audioManager?.unregisterAudioDeviceCallback(deviceCallback)
        } catch (e: Exception) {
            DolbyConstants.dlog(TAG, "unregisterAudioDeviceCallback failed: ${e.message}")
        }
        callbackRegistered = false
    }

    companion object {
        private const val TAG = "DolbyActivity"
    }
}
