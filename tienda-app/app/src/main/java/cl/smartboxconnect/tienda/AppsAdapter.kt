package cl.smartboxconnect.tienda

import android.content.Context
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.view.ViewOutlineProvider
import android.widget.BaseAdapter
import android.widget.ImageView
import android.widget.TextView

/** Filas de apps: icono, nombre, detalle y botón de acción (descargar / instalada / actualizar). */
class AppsAdapter(private val ctx: Context) : BaseAdapter() {
    private var items: List<AppItem> = emptyList()
    var grande = false

    fun set(lista: List<AppItem>) {
        items = lista
        notifyDataSetChanged()
    }

    override fun getCount() = items.size
    override fun getItem(position: Int): AppItem = items[position]
    override fun getItemId(position: Int) = position.toLong()

    override fun getView(position: Int, convertView: View?, parent: ViewGroup?): View {
        val v = convertView ?: LayoutInflater.from(ctx).inflate(R.layout.item_fila, parent, false).also {
            val ic = it.findViewById<ImageView>(R.id.icono)
            ic.outlineProvider = ViewOutlineProvider.BACKGROUND
            ic.clipToOutline = true
            val lado = Modo.dp(ctx, if (grande) 60 else 52)
            ic.layoutParams.width = lado
            ic.layoutParams.height = lado
            it.minimumHeight = Modo.dp(ctx, if (grande) 80 else 70)
            it.findViewById<TextView>(R.id.nombre).textSize = if (grande) 20f else 17f
        }
        val app = items[position]
        Imagenes.cargar(v.findViewById(R.id.icono), app.icono)
        v.findViewById<TextView>(R.id.nombre).text = app.nombre

        val estado = Instalador.estado(ctx, app)
        val partes = mutableListOf<String>()
        when (estado) {
            Estado.INSTALADA -> partes += "Instalada"
            Estado.ACTUALIZAR -> partes += "Nueva versión disponible"
            Estado.NO_INSTALADA -> {
                if (app.version.isNotBlank()) partes += "v${app.version}"
                if (app.tamano.isNotBlank()) partes += app.tamano
            }
        }
        if (app.destacada && estado == Estado.NO_INSTALADA) partes.add(0, "★ Destacada")
        v.findViewById<TextView>(R.id.detalle).text = partes.joinToString("  ·  ")

        v.findViewById<ImageView>(R.id.accion).setImageResource(
            when (estado) {
                Estado.INSTALADA -> R.drawable.ic_listo
                Estado.ACTUALIZAR -> R.drawable.ic_actualizar
                Estado.NO_INSTALADA -> R.drawable.ic_descargar
            }
        )
        return v
    }
}
