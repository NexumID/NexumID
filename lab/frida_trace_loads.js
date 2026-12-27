// Trazas no destructivas para la app propia del laboratorio.
// Solo registra cargas de bibliotecas; no extrae DEX ni reconstruye código.
const dlopen = Module.findExportByName(null, "dlopen");
if (dlopen) {
  Interceptor.attach(dlopen, {
    onEnter(args) {
      this.path = args[0].readCString();
    },
    onLeave(retval) {
      if (this.path) send({ event: "dlopen", path: this.path, result: retval.toString() });
    }
  });
}

