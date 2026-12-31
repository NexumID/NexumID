package cl.smartboxconnect.boxi.ui

import android.view.LayoutInflater
import android.view.ViewGroup
import cl.smartboxconnect.boxi.databinding.ItemRowBinding

/** Fila con título, detalle y flecha. */
fun addRow(inflater: LayoutInflater, parent: ViewGroup, title: String, detail: String, onClick: () -> Unit) {
    val row = ItemRowBinding.inflate(inflater, parent, true)
    row.rowTitle.text = title
    row.rowDetail.text = detail
    row.root.setOnClickListener { onClick() }
}
