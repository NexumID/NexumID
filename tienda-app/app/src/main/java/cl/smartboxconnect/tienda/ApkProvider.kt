package cl.smartboxconnect.tienda

import android.content.ContentProvider
import android.content.ContentValues
import android.database.Cursor
import android.database.MatrixCursor
import android.net.Uri
import android.os.ParcelFileDescriptor
import android.provider.OpenableColumns
import java.io.File
import java.io.FileNotFoundException

/** Comparte solo los APK de la carpeta de descargas con el instalador (sin depender de AndroidX). */
class ApkProvider : ContentProvider() {
    override fun onCreate() = true

    private fun archivo(uri: Uri): File {
        val nombre = uri.lastPathSegment ?: throw FileNotFoundException()
        val limpio = File(nombre).name
        return Instalador.carpetas(context!!).map { File(it, limpio) }.firstOrNull { it.exists() }
            ?: throw FileNotFoundException(limpio)
    }

    override fun openFile(uri: Uri, mode: String): ParcelFileDescriptor? =
        ParcelFileDescriptor.open(archivo(uri), ParcelFileDescriptor.MODE_READ_ONLY)

    override fun getType(uri: Uri): String = Instalador.MIME

    override fun query(
        uri: Uri, projection: Array<out String>?, selection: String?,
        selectionArgs: Array<out String>?, sortOrder: String?
    ): Cursor {
        val f = archivo(uri)
        return MatrixCursor(arrayOf(OpenableColumns.DISPLAY_NAME, OpenableColumns.SIZE)).apply {
            addRow(arrayOf<Any>(f.name, f.length()))
        }
    }

    override fun insert(uri: Uri, values: ContentValues?): Uri? = null
    override fun delete(uri: Uri, selection: String?, selectionArgs: Array<out String>?) = 0
    override fun update(uri: Uri, values: ContentValues?, selection: String?, selectionArgs: Array<out String>?) = 0
}
