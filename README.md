# Gestión de turnos · Consultorio podológico

Proyecto académico del **Grupo 155**: **Pablo Mariasch y Bruno Ludueña**. Tutor: **Sergio Andrés Antonini**.

Este repositorio **TPFinal-Grupo-156** es la copia independiente de trabajo antes de trasladar cambios al [repositorio original 155](https://github.com/Arteok/TPFinal-Grupo-155).

## Funcionalidades

Reserva pública sin cuenta: servicio → fecha y horario → datos del paciente → solicitud pendiente. Panel profesional con sesión para administrar agenda, excepciones, servicios, pacientes, turnos e historial. Confirmación, cancelación, reprogramación, realizado y ausente. Mensajes del paciente al panel profesional, avisos manuales por WhatsApp para cambios de turno, recordatorios y cierre periódico de reservas pendientes vencidas.

## Tecnologías

| Parte | Tecnología |
|---|---|
| Backend | Java 21, Spring Boot 3.5.16, Gradle, Spring JDBC y Spring Security |
| Frontend | React 19, TypeScript, Vite y CSS responsive |
| Datos | PostgreSQL y migraciones Flyway |
| Acceso | BCrypt, sesión HttpOnly y CSRF |
| Entorno | Java, Node.js y PostgreSQL instalados localmente |

## Ejecutar en tu PC

Requisitos: **JDK 21**, **Node.js 22.12+** y **PostgreSQL 17 o compatible** instalados en Windows.

1. Crear la base local `turnos_156` y el usuario `turnos_156`, siguiendo [la guía de ejecución](docs/DESPLIEGUE.md).
2. Copiar `.env.example` como `.env` y completar `DB_PASSWORD`, `ADMIN_EMAIL` y `ADMIN_PASSWORD` (mínimo 12 caracteres). Estas contraseñas las elegís vos.
3. Abrir PowerShell en la carpeta del proyecto e iniciar el backend:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\scripts\Iniciar-Backend.ps1"
```

4. En otra terminal iniciar el frontend:

```powershell
cd frontend
npm ci
npm run dev
```

Abrir **http://localhost:5173**. API: http://localhost:8080/api. Salud: http://localhost:8080/actuator/health. El botón «Acceso profesional» utiliza las credenciales de `.env`.

`DEMO_DATA=true` agrega dos servicios ficticios y franjas de lunes a viernes de 09 a 18 únicamente al iniciar con una base vacía. Para comenzar sin ejemplos usar `false` y configurarlos desde el panel. Cambiar las variables de bootstrap después no cambia un usuario ya creado.

Flyway crea las tablas al arrancar: **no ejecutar `schema.sql` manualmente** sobre la base de la aplicación. La base `turnos_156` es propia de esta copia de trabajo. En Linux/macOS: `bash scripts/iniciar-backend.sh`.

## Pruebas

```powershell
cd backend
.\gradlew.bat test
cd ..\frontend
npm ci
npm run build
```

En Linux/macOS usar `./gradlew test`. Las pruebas usan PostgreSQL temporal real separado de la base de desarrollo. Ver [evidencia](docs/PRUEBAS.md).

## Documentación

- [Incorporar los archivos](LEEME_PRIMERO.md).
- [Estado actual](docs/ESTADO_ACTUAL.md) y [checklist actualizado](docs/CHECKLIST_ACTUALIZADO.md).
- [Cambios solicitados y actualización](docs/CAMBIOS_12_NOVIEMBRE.md).
- [Correcciones de esta revisión](docs/REVISION_FUNCIONAL.md) y [validación en tu PC](docs/VALIDACION_PC.md).
- [Implementación y límites](docs/IMPLEMENTACION.md).
- [API](docs/API.md), [ejecución y despliegue](docs/DESPLIEGUE.md) y [pruebas](docs/PRUEBAS.md).
- [Propuesta](docs/Trabajo%20Final%20IntegradorV2.md), [módulos](docs/MODULOS.md), [arquitectura de diseño](docs/ARQUITECTURA.md).
- [DER](docs/DER_Actualizado.md), [clases](docs/Diagrama_Clases_Actualizado_V2_Entrega.md), [DDL histórico](database/schema.sql).
- [Flujo Git](docs/FLUJO_GIT.md), [modelado con IA](docs/MODELADO_CON_IA.md), [IA en implementación](docs/USO_IA_DESARROLLO.md).
- [Video y defensa](docs/VIDEO_Y_DEFENSA.md).
- [Backend](backend/README.md) y [frontend](frontend/README.md).

## Entrega y límites

**Despliegue online:** pendiente de crear y verificar en las cuentas del equipo.

**Informe final PDF:** pendiente del cierre y validación del sistema.

**Video final:** pendiente de grabación y publicación por ambos integrantes.

**Validación con la profesional:** pendiente. No se atribuye validación de usuario a las pruebas técnicas.

Los scripts Windows están preparados; falta comprobarlos en el equipo. El workflow de CI está preparado, pero no se afirma que se ejecutó en GitHub.

WhatsApp es manual: abrir el enlace no comprueba entrega. Se contempla una profesional y una agenda, reservas hasta 180 días, inicios cada 30 minutos, búsqueda de hasta 200 pacientes e historial de hasta 500 turnos por paciente. No hay recuperación de contraseña ni auditoría completa. El historial usa los datos actuales de pacientes y servicios.

## Fuera del alcance del MVP

Pagos online, facturación electrónica, historia clínica integral, aplicaciones móviles nativas, múltiples consultorios, cuentas de pacientes, login con Google para pacientes, descuentos, múltiples servicios por reserva y corrimiento automático de turnos por cancelación.
