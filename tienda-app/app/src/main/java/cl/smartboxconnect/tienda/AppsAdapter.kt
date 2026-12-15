package cl.smartboxconnect.tienda

import android.content.Context
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.view.ViewOutlineProvider
import android.widget.BaseAdapter
import android.widget.ImageView
import android.widget.TextView

/**
 * TV: filas (icono, nombre, botón de descarga).
 * Celular: tarjetas grandes con botón "Descargar" / "Abrir" / "Actualizar".
 */
class AppsAdapter(private val ctx: Context) : BaseAdapter() {
    private var items: List<AppItem> = emptyList()
    var grande = false
    var alAccionar: ((AppItem) -> Unit)? = null

    /** Posición enfocada con el control en TV (-1 = ninguna). */
    var enfocado = -1

    @Suppress("DEPRECATION")
    fun marcar(v: View, foco: Boolean) {
        v.setBackgroundResource(if (foco) R.drawable.fila_foco else R.drawable.fila)
        val p = Modo.dp(ctx, 10)
        v.setPadding(p, Modo.dp(ctx, 8), Modo.dp(ctx, 12), Modo.dp(ctx, 8))
        v.findViewById<TextView>(R.id.nombre).setTextColor(if (foco) 0xFFFFFFFF.toInt() else ctx.resources.getColor(R.color.texto))
        Modo.enfocar(v, foco, 1.04f)
    }

    fun set(lista: List<AppItem>) {
        items = lista
        notifyDataSetChanged()
    }

    override fun getCount() = items.size
    override fun getItem(position: Int): AppItem = items[position]
    override fun getItemId(position: Int) = position.toLong()

    override fun getView(position: Int, convertView: View?, parent: ViewGroup?): View {
        val v = convertView ?: LayoutInflater.from(ctx)
            .inflate(if (grande) R.layout.item_fila else R.layout.item_tarjeta, parent, false).also {
                val ic = it.findViewById<ImageView>(R.id.icono)
                ic.outlineProvider = ViewOutlineProvider.BACKGROUND
                ic.clipToOutline = true
                if (grande) {
                    val lado = Modo.dp(ctx, 50)
                    ic.layoutParams.width = lado
                    ic.layoutParams.height = lado
                    it.minimumHeight = Modo.dp(ctx, 66)
                    it.findViewById<TextView>(R.id.nombre).textSize = 19f
                }
            }
        val app = items[position]
        val estado = Instalador.estado(ctx, app)
        Imagenes.cargar(v.findViewById(R.id.icono), app.icono)
        v.findViewById<TextView>(R.id.nombre).text = app.nombre

        val partes = mutableListOf<String>()
        when (estado) {
            Estado.INSTALADA -> partes += "Instalada"
            Estado.ACTUALIZAR -> partes += "Nueva versión disponible"
            Estado.NO_INSTALADA -> {
                if (app.version.isNotBlank()) partes += "v${app.version}"
                if (app.tamano.isNotBlank()) partes += app.tamano
            }
        }

        if (grande) {
            marcar(v, position == enfocado)
            if (app.destacada && estado == Estado.NO_INSTALADA) partes.add(0, "★ Destacada")
            v.findViewById<TextView>(R.id.detalle).text = partes.joinToString("  ·  ")
            v.findViewById<ImageView>(R.id.accion).setImageResource(
                when (estado) {
                    Estado.INSTALADA -> R.drawable.ic_listo
                    Estado.ACTUALIZAR -> R.drawable.ic_actualizar
                    Estado.NO_INSTALADA -> R.drawable.ic_descargar
                }
            )
        } else {
            v.findViewById<View>(R.id.destacada).visibility = if (app.destacada) View.VISIBLE else View.GONE
            v.findViewById<TextView>(R.id.detalle).text = partes.joinToString("  •  ")
            v.findViewById<TextView>(R.id.accionTexto).text = when (estado) {
                Estado.INSTALADA -> "Abrir"
                Estado.ACTUALIZAR -> "Actualizar"
                Estado.NO_INSTALADA -> "Descargar"
            }
            v.findViewById<ImageView>(R.id.accionIcono).setImageResource(
                when (estado) {
                    Estado.INSTALADA -> R.drawable.ic_abrir_blanco
                    Estado.ACTUALIZAR -> R.drawable.ic_actualizar_blanco
                    Estado.NO_INSTALADA -> R.drawable.ic_descargar_blanco
                }
            )
            v.findViewById<View>(R.id.accionBtn).setOnClickListener { alAccionar?.invoke(app) }
        }
        return v
    }
}
