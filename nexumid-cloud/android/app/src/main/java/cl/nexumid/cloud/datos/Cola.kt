package cl.nexumid.cloud.datos

import android.content.Context
import androidx.room.Dao
import androidx.room.Database
import androidx.room.Entity
import androidx.room.Insert
import androidx.room.OnConflictStrategy
import androidx.room.PrimaryKey
import androidx.room.Query
import androidx.room.Room
import androidx.room.RoomDatabase
import kotlinx.coroutines.flow.Flow

/** Un archivo del teléfono en la cola. La clave incluye la cuenta y cambia si el archivo se edita. */
@Entity(tableName = "cola")
data class EnCola(
    @PrimaryKey val clave: String,
    val cuenta: String,
    val uri: String,
    val nombre: String,
    val mime: String?,
    val tamano: Long,
    val creado: Long,
    val modificado: Long,
    val estado: String = PENDIENTE,
    val intentos: Int = 0,
    val error: String? = null,
) {
    companion object {
        const val PENDIENTE = "PENDIENTE"
        const val LISTO = "LISTO"
        const val ERROR = "ERROR"
    }
}

data class PorEstado(val estado: String, val cantidad: Int)

@Dao
interface ColaDao {
    @Insert(onConflict = OnConflictStrategy.IGNORE)
    suspend fun agregar(lista: List<EnCola>)

    @Query("SELECT * FROM cola WHERE cuenta = :cuenta AND estado = 'PENDIENTE' ORDER BY creado DESC LIMIT 1")
    suspend fun siguiente(cuenta: String): EnCola?

    @Query("SELECT COUNT(*) FROM cola WHERE cuenta = :cuenta AND estado = 'PENDIENTE'")
    suspend fun pendientes(cuenta: String): Int

    @Query("UPDATE cola SET estado = :estado, intentos = intentos + :suma, error = :error WHERE clave = :clave")
    suspend fun marcar(clave: String, estado: String, suma: Int, error: String?)

    @Query("UPDATE cola SET estado = 'PENDIENTE', intentos = 0, error = NULL WHERE cuenta = :cuenta AND estado = 'ERROR'")
    suspend fun reintentar(cuenta: String)

    @Query("DELETE FROM cola WHERE cuenta = :cuenta AND estado != 'LISTO'")
    suspend fun vaciarPendientes(cuenta: String)

    @Query("SELECT estado, COUNT(*) AS cantidad FROM cola WHERE cuenta = :cuenta GROUP BY estado")
    fun conteo(cuenta: String): Flow<List<PorEstado>>

    @Query("SELECT * FROM cola WHERE cuenta = :cuenta AND estado = 'ERROR' ORDER BY creado DESC LIMIT 50")
    fun errores(cuenta: String): Flow<List<EnCola>>
}

@Database(entities = [EnCola::class], version = 1, exportSchema = false)
abstract class Base : RoomDatabase() {
    abstract fun cola(): ColaDao

    companion object {
        fun crear(c: Context) = Room.databaseBuilder(c, Base::class.java, "nexumid.db").build()
    }
}
