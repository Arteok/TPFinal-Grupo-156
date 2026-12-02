# Actualizar la versión que ya tenés funcionando

Esta actualización incluye los cambios de horarios, presentación, mensajes y avisos manuales por WhatsApp.

1. Detené frontend y backend con Ctrl+C.
2. Extraé el ZIP y copiá el contenido de `TPFinal-Grupo-156` sobre tu carpeta actual, reemplazando los archivos. Conservá tu `.env` y la carpeta `.git` si existe. El ZIP no contiene credenciales ni historial Git.
3. No borres ni recrees la base. Al iniciar, Flyway aplica la nueva migración V3 y conserva los turnos existentes.
4. Abrí PowerShell en la raíz:

```powershell
$env:JAVA_HOME = "C:\Program Files\Java\jdk-21"
$env:Path = "$env:JAVA_HOME\bin;$env:Path"
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\scripts\Iniciar-Backend.ps1"
```

5. En otra terminal:

```powershell
cd frontend
npm.cmd ci
npm.cmd run dev
```

Abrí http://localhost:5173 y recargá con Ctrl+F5. Ver `docs/CAMBIOS_12_NOVIEMBRE.md` para el detalle y la prueba de cada cambio. No requiere Docker.

En WhatsApp el envío sigue siendo manual: abrí el mensaje preparado, envialo y luego marcá «Enviado». Cerrar el aviso permite retomarlo desde «Avisos WhatsApp».
