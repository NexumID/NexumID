package cl.smartboxconnect.tienda

/**
 * Enlaces de la tienda. El catálogo y los códigos se administran desde nexumid.cl/tienda-panel/
 */
object Config {
    private const val REPO = "https://raw.githubusercontent.com/NexumID/NexumID/main"

    /** Catálogo de apps (lo escribe el panel). */
    const val CATALOGO_URL = "$REPO/tienda/apps.json"

    /** Huellas de los códigos de acceso (lo escribe el panel). */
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
