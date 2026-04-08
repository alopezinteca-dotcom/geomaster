package com.example.geomaster.mocklocation

import android.annotation.SuppressLint
import android.content.Context
import android.location.Location
import android.location.LocationManager
import android.os.SystemClock

class MockLocationInjector(private val context: Context) {

    private val locationManager =
        context.getSystemService(Context.LOCATION_SERVICE) as LocationManager

    private val providers = listOf(
        LocationManager.GPS_PROVIDER,
        LocationManager.NETWORK_PROVIDER
    )

    @SuppressLint("MissingPermission")
    fun startMock(latitude: Double, longitude: Double, accuracy: Float) {
        for (provider in providers) {
            try {
                locationManager.removeTestProvider(provider)
            } catch (_: Exception) { }

            try {
                locationManager.addTestProvider(
                    provider,
                    false,
                    false,
                    false,
                    false,
                    true,
                    true,
                    true,
                    0,
                    5
                )
                locationManager.setTestProviderEnabled(provider, true)
            } catch (e: SecurityException) {
                throw SecurityException("Mock location no activada en opciones de desarrollador")
            }
        }

        updateMock(latitude, longitude, accuracy)
    }

    @SuppressLint("MissingPermission")
    fun updateMock(latitude: Double, longitude: Double, accuracy: Float) {
        for (provider in providers) {
            val location = Location(provider).apply {
                this.latitude = latitude
                this.longitude = longitude
                this.accuracy = accuracy
                this.time = System.currentTimeMillis()
                this.elapsedRealtimeNanos = SystemClock.elapsedRealtimeNanos()
            }
            try {
                locationManager.setTestProviderLocation(provider, location)
            } catch (_: Exception) { }
        }
    }

    fun stopMock() {
        for (provider in providers) {
            try {
                locationManager.setTestProviderEnabled(provider, false)
                locationManager.removeTestProvider(provider)
            } catch (_: Exception) { }
        }
    }
}