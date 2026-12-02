# Revisión funcional antes de organizar los commits

Fecha: 12/11/2026. Copia de trabajo 156; el repositorio oficial 155 no recibió estos cambios durante la revisión.

## Correcciones y mejoras

| Situación | Cambio realizado | Comprobación |
|---|---|---|
| Al registrar o eliminar una excepción se descartaban los horarios aún sin guardar. | La actualización de excepciones conserva el borrador de franjas y se muestra un aviso de cambios pendientes. | Se reprodujo la pérdida de 09:15 a 09:00; después se verificó que agregar y eliminar excepciones conservan 09:15. |
| El alta administrativa sólo mostraba los primeros 200 pacientes. | Se agregó búsqueda por nombre, apellido o teléfono dentro del alta de turno. | Con 201 pacientes ficticios adicionales se encontró y seleccionó un paciente fuera de la lista inicial. |
| Buscar una barra invertida no encontraba su coincidencia literal. | Se escapa antes que los comodines de LIKE. | Prueba de regresión con barra invertida, guion bajo y porcentaje. |
| Una consulta fallida podía dejar opciones de horario de una consulta anterior. | Se limpia la selección y el listado al consultar nuevamente. | Recorridos de alta y reprogramación, con estados de carga y selección nueva. |
| Las ventanas y selectores tenían nombres accesibles poco precisos. | Títulos enlazados al diálogo y etiquetas explícitas en los selectores. | Ventana de historial identificable por su título y cierre con Escape. |
| Código concentrado en líneas largas. | Formato consistente en Java, React, TypeScript y CSS. | Compilación, pruebas y comprobación de formato posteriores. |
| Windows PowerShell podía interpretar incorrectamente tildes del archivo de entorno. | Lectura explícita de .env en UTF-8. | Revisión estática; pendiente de comprobar en el Windows del equipo. |

## Resultado técnico

50 pruebas de backend y 25 comprobaciones de navegador satisfactorias. Evidencia en [PRUEBAS.md](PRUEBAS.md).

## Próximo paso

Ejecutar la aplicación en la PC del equipo siguiendo [VALIDACION_PC.md](VALIDACION_PC.md). Registrar los resultados reales y los ajustes que surjan. Después organizar la incorporación al 156: Pablo revisa el backend y Bruno el frontend; integración, documentación y publicación se trabajan entre ambos. No se crearon commits ni se atribuyeron revisiones a ninguno de los integrantes durante esta revisión automática.
