package cl.smartboxconnect.tienda

import android.content.Context
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.BaseAdapter
import android.widget.TextView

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

    @Suppress("DEPRECATION")
    override fun getView(position: Int, convertView: View?, parent: ViewGroup?): View {
        val v = convertView ?: LayoutInflater.from(ctx).inflate(R.layout.item_app, parent, false)
        val app = items[position]
        val icono = v.findViewById<android.widget.ImageView>(R.id.icono)
        val lado = Modo.dp(ctx, if (grande) 88 else 64)
        if (icono.layoutParams.width != lado) { icono.layoutParams.width = lado; icono.layoutParams.height = lado }
        v.findViewById<TextView>(R.id.nombre).textSize = if (grande) 16f else 14f
        Imagenes.cargar(icono, app.icono)
        v.findViewById<TextView>(R.id.nombre).text = app.nombre
        v.findViewById<TextView>(R.id.version).text = if (app.version.isBlank()) app.categoria else "v${app.version}"

        val codigo = v.findViewById<TextView>(R.id.codigo)
        if (app.codigo.isBlank()) codigo.visibility = View.GONE
        else {
            codigo.visibility = View.VISIBLE
            codigo.text = "Código ${app.codigo}"
        }

        val estado = v.findViewById<TextView>(R.id.estado)
        val res = ctx.resources
        when (Instalador.estado(ctx, app)) {
            Estado.INSTALADA -> {
                estado.text = "✓ Instalada"; estado.setTextColor(res.getColor(R.color.verde))
            }
            Estado.ACTUALIZAR -> {
                estado.text = "⬆ Actualizar"; estado.setTextColor(res.getColor(R.color.cian))
            }
            Estado.NO_INSTALADA -> {
                estado.text = if (app.destacada) "★ Destacada" else "Descargar"
                estado.setTextColor(res.getColor(R.color.gris))
            }
        }
        return v
    }
}
