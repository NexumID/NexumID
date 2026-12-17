package com.nexumid.ghost

import kotlin.math.PI
import kotlin.math.cos
import kotlin.math.sqrt
import kotlin.random.Random

/** Punto al azar dentro de una ciudad o comuna de Chile. */
data class GeoPoint(val city: String, val region: String, val lat: Double, val lon: Double, val accuracy: Double)

object ChileLocations {

    private data class City(val name: String, val region: String, val lat: Double, val lon: Double, val radiusKm: Double)

    private val cities = listOf(
        City("Arica", "Arica y Parinacota", -18.4783, -70.3126, 3.0),
        City("Iquique", "Tarapacá", -20.2307, -70.1357, 3.0),
        City("Alto Hospicio", "Tarapacá", -20.2686, -70.1003, 2.0),
        City("Calama", "Antofagasta", -22.4544, -68.9294, 3.0),
        City("San Pedro de Atacama", "Antofagasta", -22.9087, -68.1997, 1.0),
        City("Antofagasta", "Antofagasta", -23.6509, -70.3975, 4.0),
        City("Copiapó", "Atacama", -27.3668, -70.3323, 3.0),
        City("Vallenar", "Atacama", -28.5708, -70.7581, 2.0),
        City("La Serena", "Coquimbo", -29.9045, -71.2489, 3.0),
        City("Coquimbo", "Coquimbo", -29.9533, -71.3436, 3.0),
        City("Ovalle", "Coquimbo", -30.6015, -71.1990, 2.0),
        City("Valparaíso", "Valparaíso", -33.0472, -71.6127, 2.5),
        City("Viña del Mar", "Valparaíso", -33.0245, -71.5518, 3.0),
        City("Quilpué", "Valparaíso", -33.0475, -71.4425, 2.0),
        City("San Antonio", "Valparaíso", -33.5933, -71.6217, 2.0),
        City("Los Andes", "Valparaíso", -32.8337, -70.5983, 2.0),
        City("Santiago Centro", "Metropolitana", -33.4489, -70.6693, 2.0),
        City("Providencia", "Metropolitana", -33.4314, -70.6093, 1.5),
        City("Ñuñoa", "Metropolitana", -33.4569, -70.5970, 1.5),
        City("Las Condes", "Metropolitana", -33.4080, -70.5670, 2.5),
        City("Maipú", "Metropolitana", -33.5110, -70.7580, 3.0),
        City("Puente Alto", "Metropolitana", -33.6117, -70.5758, 3.0),
        City("La Florida", "Metropolitana", -33.5227, -70.5980, 2.5),
        City("Pudahuel", "Metropolitana", -33.4400, -70.7600, 2.5),
        City("San Bernardo", "Metropolitana", -33.5922, -70.6996, 2.5),
        City("Quilicura", "Metropolitana", -33.3600, -70.7300, 2.0),
        City("Rancagua", "O'Higgins", -34.1708, -70.7444, 3.0),
        City("San Fernando", "O'Higgins", -34.5853, -70.9890, 2.0),
        City("Curicó", "Maule", -34.9828, -71.2394, 2.5),
        City("Talca", "Maule", -35.4264, -71.6554, 3.0),
        City("Linares", "Maule", -35.8467, -71.5931, 2.0),
        City("Chillán", "Ñuble", -36.6066, -72.1034, 3.0),
        City("Concepción", "Biobío", -36.8270, -73.0503, 3.0),
        City("Talcahuano", "Biobío", -36.7249, -73.1168, 2.0),
        City("Coronel", "Biobío", -37.0300, -73.1500, 2.0),
        City("Los Ángeles", "Biobío", -37.4697, -72.3537, 3.0),
        City("Temuco", "Araucanía", -38.7359, -72.5904, 3.0),
        City("Villarrica", "Araucanía", -39.2857, -72.2279, 1.5),
        City("Pucón", "Araucanía", -39.2823, -71.9545, 1.5),
        City("Valdivia", "Los Ríos", -39.8142, -73.2459, 2.5),
        City("Osorno", "Los Lagos", -40.5739, -73.1336, 2.5),
        City("Puerto Varas", "Los Lagos", -41.3195, -72.9854, 1.5),
        City("Puerto Montt", "Los Lagos", -41.4693, -72.9424, 3.0),
        City("Ancud", "Los Lagos", -41.8697, -73.8203, 1.5),
        City("Castro", "Los Lagos", -42.4721, -73.7732, 1.5),
        City("Coyhaique", "Aysén", -45.5712, -72.0685, 2.0),
        City("Puerto Natales", "Magallanes", -51.7236, -72.5064, 1.5),
        City("Punta Arenas", "Magallanes", -53.1638, -70.9171, 3.0)
    )

    fun random(r: Random = Random(System.nanoTime())): GeoPoint {
        val c = cities.random(r)
        // Punto uniforme dentro de un círculo de radiusKm alrededor del centro
        val dist = c.radiusKm * sqrt(r.nextDouble())
        val ang = r.nextDouble() * 2 * PI
        val dLat = (dist * kotlin.math.sin(ang)) / 111.32
        val dLon = (dist * cos(ang)) / (111.32 * cos(c.lat * PI / 180))
        val acc = listOf(12.0, 18.0, 25.0, 35.0, 48.0, 65.0).random(r)
        return GeoPoint(c.name, c.region, c.lat + dLat, c.lon + dLon, acc)
    }
}
