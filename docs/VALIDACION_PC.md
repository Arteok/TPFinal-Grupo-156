# Validación en la PC del equipo

Esta comprobación se realiza sobre la copia **TPFinal-Grupo-156**, con Java, Node.js y PostgreSQL instalados localmente. Los datos del modo de ejemplo son ficticios.

## 1. Comprobar el entorno

En PowerShell:

```powershell
java --version
javac --version
node --version
npm --version
```

Se requiere JDK 21, Node.js 22.12+ y PostgreSQL 17 o compatible. Si algún comando falla, resolver ese punto antes de avanzar. No hace falta instalar Gradle por separado.

## 2. Preparar la base y las variables

Seguir [DESPLIEGUE.md](DESPLIEGUE.md): crear la base `turnos_156` con su usuario y completar `.env`. La contraseña de PostgreSQL y la del acceso profesional cumplen funciones distintas. No enviar sus valores en capturas ni subir el archivo privado a Git.

## 3. Iniciar el sistema

Desde la carpeta local, primera terminal:

```powershell
.\scripts\Iniciar-Backend.ps1
```

Dejarla abierta. En otra terminal:

```powershell
cd frontend
npm ci
npm run dev
```

Abrir http://localhost:5173. El backend responde en http://localhost:8080/actuator/health.

## 4. Recorridos a comprobar

| Prueba | Resultado esperado |
|---|---|
| Consultar servicios y horarios de una fecha de atención. | Servicios activos y horarios libres. |
| Reservar con nombre, apellido y teléfono ficticios. | Solicitud registrada como pendiente. |
| Entrar como profesional y abrir el día reservado. | Turno visible con los datos ingresados. |
| Confirmar y reprogramar el turno. | Conserva confirmado y recalcula el fin. |
| Intentar otra reserva superpuesta. | Rechazo sin crear otro turno. |
| Cancelar un turno. | Estado cancelado y horario liberado. |
| Crear/editar/desactivar un servicio. | Datos actualizados; el inactivo no se ofrece públicamente. |
| Crear, buscar, editar y desactivar un paciente. | Conserva registro e historial; inactivos fuera del alta de turnos. |
| Editar un horario sin guardarlo y agregar/quitar una excepción. | Conserva el horario pendiente y muestra aviso. |
| Intentar bloquear una fecha con un turno activo. | Explica el conflicto y conserva los datos anteriores. |
| Revisar recordatorios de un confirmado próximo con aceptación. | Mensaje manual disponible y marcado de envío. |
| Recargar la página y cerrar sesión. | Conserva datos; al cerrar vuelve al acceso profesional. |
| Abrir en pantalla angosta o en el modo móvil del navegador. | Formularios utilizables sin desborde de página. |

Los recordatorios son manuales: abrir WhatsApp no comprueba entrega. Para realizado/ausente debe haber llegado la hora de un turno confirmado.

## 5. Pruebas automáticas

Desde backend: `.\gradlew.bat test`. Desde frontend: `npm run build` y `npm run format:check`. El reporte JUnit queda en `backend/build/reports/tests/test/index.html`.

Registrar qué probaron, el resultado, cualquier error y quién lo revisó. Con esta comprobación terminada se puede organizar la incorporación en commits reales de backend y frontend.
