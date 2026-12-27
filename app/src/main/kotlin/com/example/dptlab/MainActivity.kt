package com.example.dptlab

import android.app.Activity
import android.os.Bundle
import android.widget.TextView

class MainActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val value = calculateChallenge(7, 5)
        setContentView(TextView(this).apply {
            text = "DPT Security Lab\n\nResultado de prueba: $value"
            textSize = 22f
            setPadding(32, 64, 32, 32)
        })
    }

    private fun calculateChallenge(a: Int, b: Int): Int = (a * 31) xor (b * 17)
}

