# Verificación de los cambios — 12/11/2026

Pruebas técnicas con datos ficticios y PostgreSQL real temporal, separado de la base del usuario. No representan validación con la profesional, ejecución de esta actualización en Windows ni despliegue online.

## Backend

**57 pruebas: 0 fallas, 0 errores y 0 omitidas.** Java 21, Gradle 8.14.3, Spring Boot 3.5.16 y PostgreSQL temporal. Construcción `test bootJar` correcta.

- Migración desde una base V2 con paciente y turno existente a V3: conserva nombre, estado y horario a :15; sólo aplica una migración adicional.
- Disponibilidad y validación en :00/:30, incluso con franjas que empiezan a :15. Rechaza reservas y reprogramaciones fuera de la nueva grilla; conserva turnos previos y respeta sus intervalos.
- Solapamientos, turnos contiguos, recesos, cierre de franja, excepciones, reservas pasadas o lejanas, servicios y pacientes.
- 12 reservas concurrentes al mismo inicio; exactamente una reserva. También 12 solicitudes alternando 09:00/09:30 para un servicio de 60 minutos; exactamente una reserva.
- Matriz de 25 transiciones de estados; cierre de pendientes vencidos, CSRF, login y respuesta pública filtrada.
- Mensajes: validación, persistencia, normalización de teléfono, listado sólo con sesión profesional, lectura persistente y CSRF obligatorio. Enviar un mensaje no modifica turnos.
- Avisos: confirmación, reprogramación con horarios anterior/nuevo, cancelación, estado pendiente explícito, persistencia de enviados y pendientes, marcado idempotente, descarte de avisos anteriores sin enviar y rechazo del marcado de un aviso descartado. Las acciones fallidas no generan avisos. El cierre automático descarta avisos obsoletos.

Ver [resumen JUnit](evidencias/junit-resumen.xml) y [construcción](evidencias/backend-build.txt). Código de pruebas en `backend/src/test/java`. Ejecutar `./gradlew test` o `.\gradlew.bat test` desde backend; no requiere Docker ni la base local.

## Interfaz integrada con API

TypeScript, `npm run build` y `npm run format:check` correctos. Se ejecutaron **8 recorridos con React Testing Library/JSDOM contra la API real y PostgreSQL temporal**:

1. Marca con mayúscula, acceso con clase de botón y contenido del pie sin texto horario.
2. Contacto público: error de teléfono inválido y mensaje guardado.
3. Reserva completa usando horarios cada 30 minutos.
4. Contacto posterior a reserva con referencia precargada.
5. Bandeja privada: texto tratado como texto (incluyendo etiquetas HTML), destinatario WhatsApp correcto y lectura que persiste al salir y volver.
6. Confirmación abre aviso correcto y conserva el pendiente al cerrar.
7. Reprogramación reemplaza el aviso anterior; marcado manual pasa a enviados y permanece consultable.
8. Cancelación guarda el estado y ofrece el texto correspondiente.

Ver [resultado de interfaz](evidencias/interfaz-actualizacion.json). Se inspeccionaron los enlaces y sus textos; **no se enviaron mensajes reales ni se comprobó entrega en WhatsApp**. Formato de enlaces basado en [la ayuda oficial de WhatsApp](https://faq.whatsapp.com/425247423114725/).

JSDOM no valida el aspecto visual, los tamaños ni las ventanas reales del navegador. La revisión visual y móvil de estos cambios debe completarse en el equipo. Las 25 comprobaciones de navegador en [navegador.json](evidencias/navegador.json) y las capturas existentes corresponden a la versión anterior; no se presentan como evidencia visual de esta actualización.

## Pendientes

Comprobar la actualización en Windows, revisar el diseño en navegador y móvil, envío manual real a un número de prueba, validación con la profesional, despliegue online y backups. Ver [actualización y recorrido local](CAMBIOS_12_NOVIEMBRE.md) y [VALIDACION_PC.md](VALIDACION_PC.md). El workflow CI está preparado; no se afirma que se ejecutó en GitHub.
