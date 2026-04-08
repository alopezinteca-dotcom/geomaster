package com.example.geomaster.mocklocation

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.Service
import android.content.Context
import android.content.Intent
import android.os.Build
import android.os.IBinder
import androidx.core.app.NotificationCompat

class MockLocationService : Service() {

    private lateinit var injector: MockLocationInjector
    private val channelId = "mock_location_channel"

    override fun onCreate() {
        super.onCreate()
        injector = MockLocationInjector(this)
        createNotificationChannel()
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {

        // Nota: Asegúrate de que en MainActivity enviemos exactamente la acción "STOP"
        if (intent?.action == "STOP") {
            injector.stopMock()
            stopForeground(true)
            stopSelf()
            return START_NOT_STICKY
        }

        val lat = intent?.getDoubleExtra("LATITUDE", 0.0) ?: 0.0
        val lng = intent?.getDoubleExtra("LONGITUDE", 0.0) ?: 0.0
        val acc = intent?.getFloatExtra("ACCURACY", 5f) ?: 5f

        val notification = buildNotification()
        startForeground(1, notification)

        try {
            injector.startMock(lat, lng, acc)
        } catch (_: SecurityException) {
            // Si el usuario revocó el permiso desde las opciones de desarrollador 
            // mientras el servicio iba a arrancar, nos detenemos limpiamente.
            stopSelf()
        }

        return START_STICKY
    }

    override fun onBind(intent: Intent?): IBinder? {
        // Expandido para evitar compresión en una sola línea
        return null
    }

    override fun onDestroy() {
        injector.stopMock()
        super.onDestroy()
    }

    private fun createNotificationChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = NotificationChannel(
                channelId,
                "Mock Location",
                NotificationManager.IMPORTANCE_LOW
            )
            
            val notificationManager = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            notificationManager.createNotificationChannel(channel)
        }
    }

    private fun buildNotification(): Notification {
        // Expandido para evitar compresión en una sola línea
        val builder = NotificationCompat.Builder(this, channelId)
            .setContentTitle("GeoMaster")
            .setContentText("Mock Location activa")
            .setSmallIcon(android.R.drawable.ic_menu_mylocation)
            .setOngoing(true)
            
        return builder.build()
    }
}