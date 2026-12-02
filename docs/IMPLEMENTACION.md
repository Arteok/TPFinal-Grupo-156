# Implementación del MVP

Proyecto académico Grupo 155; copia de trabajo 156. El alcance fue aprobado por tutor y comité, según confirmó Pablo.

## Módulos

Reserva sin cuenta; sesión de la profesional; servicios; pacientes; configuración semanal y excepciones de días completos; turnos y estados; recordatorios manuales por WhatsApp; cierre de pendientes vencidos cada 60 segundos.

## Decisiones

- Java 21 y Spring Boot por capas: Controller, Service, Repository, Domain y DTO.
- Spring JDBC y consultas parametrizadas para hacer explícito el bloqueo transaccional y evitar complejidad de mapeo ORM.
- PostgreSQL con migraciones Flyway. Fechas de turnos como OffsetDateTime/TIMESTAMPTZ; horarios locales en America/Argentina/Ushuaia.
- React/TypeScript/Vite, con componentes separados para cada área funcional.
- Reserva hasta 180 días. Inicios cada 30 minutos, en :00 y :30. El turno completo debe caber dentro de una franja y del mismo día.
- Paciente independiente, sin cuenta. Reutilización sólo por coincidencia de nombre, apellido y teléfono normalizado; no se sobrescriben datos desde la reserva pública. Un teléfono puede ser compartido.
- Cambiar franjas o agregar excepciones no puede invalidar turnos activos existentes. Primero deben cancelarse o reprogramarse.
- Cambiar la duración de un servicio no cambia los turnos ya guardados. Reprogramar recalcula la duración vigente y reinicia el recordatorio enviado.
- PENDIENTE → CONFIRMADO/CANCELADO. CONFIRMADO → REALIZADO/AUSENTE/CANCELADO. Estados terminales no se reabren. Realizado y ausente requieren que haya llegado la hora del turno.

## Concurrencia

Todas las escrituras de agenda y turnos bloquean la misma fila de agenda con `SELECT ... FOR UPDATE`, dentro de una transacción Spring. Después se verifican franjas, excepciones y solapamientos sobre los datos confirmados. El protocolo funciona también entre instancias de la API que comparten PostgreSQL.

Los intervalos son [inicio, fin): se permiten turnos contiguos. El índice único original refuerza los inicios iguales. No hay restricción de exclusión de rangos: una escritura externa que omita la API debe respetar el mismo protocolo de bloqueo.

## Seguridad

Contraseñas BCrypt, sesión HttpOnly de 30 minutos, CSRF activo y rutas administrativas por rol. El frontend obtiene un token CSRF desde la sesión y lo envía en las escrituras. Login protege contra fijación de sesión; logout la invalida. No se usan contraseñas predeterminadas de acceso ni tokens de autenticación en localStorage. CORS usa orígenes explícitos. La respuesta pública de una reserva no expone teléfono ni identificador del paciente.

## Límites

Una profesional y una agenda. Mensajes recibidos desde un formulario público y visibles sólo para la profesional, sin chat en tiempo real ni verificación de identidad del remitente. WhatsApp manual: avisos de acciones administrativas y, por separado, recordatorios de confirmados próximos en 48 horas con aceptación del paciente; abrir WhatsApp no confirma envío ni entrega. Dos operadores podrían enviar simultáneamente un recordatorio manual. Búsqueda de 200 pacientes e historial de 500 turnos. Los datos del historial son los actuales, no una auditoría inmutable. No hay recuperación de contraseña, pagos, historia clínica, cuentas de pacientes ni API de envío automático.

Validación con usuarios, despliegue, backups y endurecimiento operativo siguen pendientes. Las propuestas y diagramas de septiembre se conservan como documentación histórica.

## Ajustes de revisión funcional

La configuración de excepciones conserva los borradores de franjas sin guardar y avisa de cambios pendientes. El alta administrativa permite buscar pacientes para encontrar registros fuera de los primeros 200 resultados iniciales. Las ventanas tienen título accesible y los selectores etiquetas explícitas. El detalle y las comprobaciones están en [REVISION_FUNCIONAL.md](REVISION_FUNCIONAL.md).

## Mensajes y avisos (12/11/2026)

Flyway V3 agrega `mensaje_paciente` y `aviso_whatsapp` sobre la base existente. El paciente informa nombre, teléfono, referencia opcional y mensaje (hasta 1000 caracteres); no consulta datos privados ni cambia el estado del turno. La profesional ve hasta 500 mensajes, primero los no leídos, puede marcarlos leídos y responder por WhatsApp. Los datos del formulario son declarados por el remitente: verificar el turno y la identidad antes de modificarlo.

Cada alta administrativa, confirmación, reprogramación, cancelación, realizado o ausente guarda un aviso con texto y teléfono de ese momento en la misma transacción del turno. Una acción fallida no genera aviso. Un cambio posterior descarta avisos anteriores sin enviar y conserva los enviados. Consultar o abrir un enlace no marca envío. El botón «Marcar enviado» registra una declaración manual con fecha, no entrega ni lectura de WhatsApp. No se envían mensajes automáticamente. El cierre automático de pendientes vencidos no genera avisos; la reserva pública tampoco genera avisos de solicitud.

Los avisos operativos usan el teléfono informado para gestionar el turno, explicado en la reserva. El checkbox de recordatorios mantiene su finalidad opcional; no se usa para activar los avisos de cambios. El formulario de contacto avisa que la profesional puede responder por WhatsApp. Se requiere número internacional completo para que el enlace funcione; se conservó la validación general de teléfonos (8 a 15 dígitos). No hay suscripción al servicio de Meta ni sincronización de mensajes entrantes de WhatsApp.

Los inicios nuevos son :00/:30 incluso si una franja empieza a :15. Se respeta la duración del servicio y se conservan turnos previos a :15/:45, que siguen bloqueando su intervalo. La zona horaria del negocio sigue siendo Ushuaia, aunque se quitó el texto del pie.
