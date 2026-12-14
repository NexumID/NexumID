package cl.smartboxconnect.tienda

/**
 * Enlaces de la tienda. El catálogo y los códigos se administran desde nexumid.cl/tienda-panel/
 */
object Config {
    private const val REPO = "https://raw.githubusercontent.com/NexumID/NexumID/main"

    /** Catálogo de apps (lo escribe el panel). */
    const val CATALOGO_URL = "$REPO/tienda/apps.json"

    /** Dirección del servidor de códigos (la escribe GitHub al publicar el Worker). */
    const val API_JSON = "$REPO/tienda/api.json"

    /** Última versión de la propia tienda (la escribe GitHub al compilar). */
    const val ACTUALIZACION_URL = "$REPO/tienda/actualizacion.json"

    /** Respaldo sin servidor: huellas de los códigos de acceso (lo escribe el panel). */
    const val ACCESOS_URL = "$REPO/tienda/accesos.json"

    /** Número de WhatsApp de soporte, con código de país y sin "+". Vacío = oculta el botón. */
    const val WHATSAPP = "56926097948"

    /**
     * Si alguien escribe un código numérico que NO está en el catálogo,
     * la tienda puede intentar descargarlo como código Downloader (aftv.news).
     */
    const val CODIGOS_EXTERNOS = true
    const val URL_CODIGO = "https://aftv.news/{codigo}"
}
