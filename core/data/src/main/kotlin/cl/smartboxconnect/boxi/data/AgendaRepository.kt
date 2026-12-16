package cl.smartboxconnect.boxi.data

import android.content.Context
import cl.smartboxconnect.boxi.engine.agenda.Agenda
import cl.smartboxconnect.boxi.engine.agenda.Flow
import cl.smartboxconnect.boxi.engine.agenda.FlowStep
import cl.smartboxconnect.boxi.engine.agenda.Slot
import cl.smartboxconnect.boxi.engine.agenda.Visit
import cl.smartboxconnect.boxi.engine.agenda.VisitStatus
import org.json.JSONArray
import org.json.JSONObject
import java.util.concurrent.CopyOnWriteArrayList

/**
 * Guarda la agenda (horas, visitas, reservas en curso y lista de espera).
 * El servicio de WhatsApp y la pantalla Agenda la cambian a la vez, por eso
 * todo cambio pasa por [update], que lee, cambia y guarda de una sola vez.
 */
class AgendaRepository(context: Context) {

    private val prefs = context.applicationContext.getSharedPreferences("boxi_agenda", Context.MODE_PRIVATE)
    private val listeners = CopyOnWriteArrayList<() -> Unit>()
    private var cached: Agenda? = null

    @Synchronized
    fun get(): Agenda = (cached ?: load().also { cached = it }).deepCopy()

    /** Cambia la agenda y la guarda. Devuelve lo que devuelva [change]. */
    fun <T> update(change: (Agenda) -> T): T {
        val result: T
        synchronized(this) {
            val a = cached ?: load()
            result = change(a)
            cached = a
            prefs.edit().putString(KEY, toJson(a)).apply()
        }
        listeners.forEach { it() }
        return result
    }

    fun exportJson(): String = toJson(get())

    fun importJson(text: String): Boolean = try {
        val a = fromJson(text)
        update { cur ->
            cur.slots.clear(); cur.slots.addAll(a.slots)
            cur.visits.clear(); cur.visits.addAll(a.visits)
            cur.flows.clear()
            cur.waitlist.clear(); cur.waitlist.addAll(a.waitlist)
            cur.nextId = maxOf(cur.nextId, a.nextId)
        }
        true
    } catch (e: Exception) {
        false
    }

    fun addListener(l: () -> Unit) { listeners.add(l) }
    fun removeListener(l: () -> Unit) { listeners.remove(l) }

    private fun load(): Agenda =
        prefs.getString(KEY, null)?.let { runCatching { fromJson(it) }.getOrNull() } ?: Agenda()

    // ───────────── JSON ─────────────

    private fun toJson(a: Agenda): String = JSONObject().apply {
        put("version", 1)
        put("nextId", a.nextId)
        put("slots", JSONArray().apply {
            a.slots.forEach { put(JSONObject().put("id", it.id).put("day", it.day).put("time", it.time).put("capacity", it.capacity)) }
        })
        put("visits", JSONArray().apply {
            a.visits.forEach { v ->
                put(
                    JSONObject().put("id", v.id).put("contact", v.contact).put("slotId", v.slotId).put("day", v.day)
                        .put("time", v.time).put("status", v.status.name).put("address", v.address)
                        .put("hasLocation", v.hasLocation).put("problem", v.problem).put("holdUntil", v.holdUntil)
                        .put("note", v.note).put("createdAt", v.createdAt).put("updatedAt", v.updatedAt)
                )
            }
        })
        put("flows", JSONArray().apply {
            a.flows.forEach { f ->
                put(
                    JSONObject().put("contact", f.contact).put("step", f.step.name)
                        .put("offered", JSONArray(f.offered)).put("visitId", f.visitId ?: "")
                        .put("addressTries", f.addressTries).put("updatedAt", f.updatedAt)
                )
            }
        })
        put("waitlist", JSONArray(a.waitlist))
    }.toString()

    private fun fromJson(text: String): Agenda {
        val o = JSONObject(text)
        val a = Agenda(nextId = o.optLong("nextId", 1))
        o.optJSONArray("slots")?.let { arr ->
            for (i in 0 until arr.length()) {
                val j = arr.getJSONObject(i)
                a.slots += Slot(j.optString("id"), j.optString("day"), j.optString("time"), j.optInt("capacity", 1))
            }
        }
        o.optJSONArray("visits")?.let { arr ->
            for (i in 0 until arr.length()) {
                val j = arr.getJSONObject(i)
                a.visits += Visit(
                    id = j.optString("id"),
                    contact = j.optString("contact"),
                    slotId = j.optString("slotId"),
                    day = j.optString("day"),
                    time = j.optString("time"),
                    status = runCatching { VisitStatus.valueOf(j.optString("status")) }.getOrDefault(VisitStatus.REQUESTED),
                    address = j.optString("address"),
                    hasLocation = j.optBoolean("hasLocation", false),
                    problem = j.optString("problem"),
                    holdUntil = j.optLong("holdUntil"),
                    note = j.optString("note"),
                    createdAt = j.optLong("createdAt"),
                    updatedAt = j.optLong("updatedAt"),
                )
            }
        }
        o.optJSONArray("flows")?.let { arr ->
            for (i in 0 until arr.length()) {
                val j = arr.getJSONObject(i)
                val offered = j.optJSONArray("offered")?.let { off -> (0 until off.length()).map { off.optString(it) } }.orEmpty()
                a.flows += Flow(
                    contact = j.optString("contact"),
                    step = runCatching { FlowStep.valueOf(j.optString("step")) }.getOrDefault(FlowStep.PICK),
                    offered = offered,
                    visitId = j.optString("visitId").ifEmpty { null },
                    addressTries = j.optInt("addressTries", 0),
                    updatedAt = j.optLong("updatedAt"),
                )
            }
        }
        o.optJSONArray("waitlist")?.let { arr -> for (i in 0 until arr.length()) a.waitlist += arr.optString(i) }
        return a
    }

    private companion object {
        const val KEY = "agenda"
    }
}
