package cl.smartboxconnect.boxiblanco

import android.app.Activity
import android.app.AlertDialog
import android.content.Intent
import android.graphics.Color
import android.os.Bundle
import android.text.InputType
import android.view.View
import android.view.ViewGroup
import android.widget.*
import kotlin.concurrent.thread

class MainActivity : Activity() {
    private lateinit var estado: TextView
    private lateinit var secciones: ListView
    private lateinit var categorias: ListView
    private lateinit var canales: ListView
    private var seccion = "live"
    private var adultoAbierto = false

    override fun onCreate(b: Bundle?) {
        super.onCreate(b)
        val raiz = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setBackgroundColor(Color.parseColor("#0B0F17"))
            setPadding(24, 16, 24, 16)
        }
        val arriba = LinearLayout(this)
        estado = TextView(this).apply { setTextColor(Color.parseColor("#00E5FF")); textSize = 20f }
        arriba.addView(estado, LinearLayout.LayoutParams(0, -2, 1f))
        arriba.addView(Button(this).apply { text = "Actualizar"; setOnClickListener { cargar() } })
        raiz.addView(arriba)

        val columnas = LinearLayout(this)
        secciones = ListView(this)
        categorias = ListView(this)
        canales = ListView(this)
        columnas.addView(secciones, LinearLayout.LayoutParams(0, -1, 2f))
        columnas.addView(categorias, LinearLayout.LayoutParams(0, -1, 2.5f))
        columnas.addView(canales, LinearLayout.LayoutParams(0, -1, 4f))
        raiz.addView(columnas, LinearLayout.LayoutParams(-1, 0, 1f))
        setContentView(raiz)

        secciones.adapter = adaptador(Datos.SECCIONES.map { it.second })
        secciones.setOnItemClickListener { _, _, i, _ -> abrirSeccion(Datos.SECCIONES[i].first) }
        cargar()
    }

    private fun adaptador(textos: List<String>) =
        object : ArrayAdapter<String>(this, android.R.layout.simple_list_item_1, textos) {
            override fun getView(p: Int, v: View?, g: ViewGroup): View =
                (super.getView(p, v, g) as TextView).apply { setTextColor(Color.WHITE) }
        }

    private fun cargar() {
        estado.text = "Boxi TV · cargando…"
        thread {
            val error = try { Datos.cargar(); false } catch (e: Exception) { true }
            runOnUiThread {
                estado.text = when {
                    error -> "Sin conexión con el panel. Toca Actualizar."
                    Datos.items.isEmpty() -> "Boxi TV está en blanco. Carga contenido desde el panel."
                    Datos.fallos > 0 -> "Boxi TV · ${Datos.fallos} lista(s) no cargaron"
                    else -> "Boxi TV"
                }
                abrirSeccion(seccion)
            }
        }
    }

    private fun abrirSeccion(id: String) {
        if (id == "adultos" && !adultoAbierto) { pedirClave(); return }
        seccion = id
        val deSeccion = Datos.items.filter { it.seccion == id }
        val nombres = listOf("Todos") + deSeccion.map { it.categoria }.distinct().sortedBy { it.lowercase() }
        categorias.adapter = adaptador(nombres)
        categorias.setOnItemClickListener { _, _, i, _ ->
            mostrar(if (i == 0) deSeccion else deSeccion.filter { it.categoria == nombres[i] })
        }
        mostrar(deSeccion)
    }

    private fun mostrar(lista: List<Item>) {
        canales.adapter = adaptador(lista.map { it.nombre })
        canales.setOnItemClickListener { _, _, i, _ ->
            val item = lista[i]
            if (item.web) {
                startActivity(Intent(this, WebActivity::class.java).putExtra("url", item.url))
            } else {
                Datos.cola = lista.filter { !it.web }
                startActivity(Intent(this, PlayerActivity::class.java)
                    .putExtra("posicion", Datos.cola.indexOf(item)))
            }
        }
    }

    private fun pedirClave() {
        val campo = EditText(this).apply {
            inputType = InputType.TYPE_CLASS_NUMBER or InputType.TYPE_NUMBER_VARIATION_PASSWORD
        }
        AlertDialog.Builder(this).setTitle("Clave +18").setView(campo)
            .setPositiveButton("Entrar") { _, _ ->
                if (campo.text.toString() == "0000") { adultoAbierto = true; abrirSeccion("adultos") }
                else Toast.makeText(this, "Clave incorrecta", Toast.LENGTH_SHORT).show()
            }
            .setNegativeButton("Cancelar", null).show()
    }
}
