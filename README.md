# Capacitación · Pasos previos

Lo que debes instalar y tener listo antes de la reunión. Sigue los pasos en orden. Instala siempre la **última versión**.

Si te trabas, envía al grupo de tu equipo el paso en el que estás, si usas Mac o Windows y una captura del error.
**Nunca envíes contraseñas ni códigos por chat.**

---

## Paso 1 · Instala la última versión de WhatsApp Business

Es una app distinta al WhatsApp normal. Busca el nombre exacto **WhatsApp Business**.

1. Abre la tienda de tu celular: [Android](https://play.google.com/store/apps/details?id=com.whatsapp.w4b) o [iPhone](https://apps.apple.com/pe/app/whatsapp-business/id1386412985).
2. Toca **Instalar**. Si dice **Actualizar**, toca Actualizar. Si dice **Abrir**, ya tienes la última versión.
3. Ábrela, acepta las condiciones y escribe tu **número de trabajo**.
4. Escribe el **código de 6 dígitos** que te llega por SMS.
5. Como nombre pon tu nombre y el de tu empresa.

**Listo cuando:** ves tus chats y tu nombre en Ajustes.
**Si falla:** si no llega el SMS, espera y toca Llamarme.

---

## Paso 2 · Tus cuentas

Usa tu correo de trabajo en ambas. Ten abierto ese correo: ahí llegan los códigos.

### Claude

1. Abre [claude.ai/login](https://claude.ai/login).
2. Escribe tu correo de trabajo y haz clic en **Continuar con correo**. No uses tu Google personal.
3. Abre tu correo y usa el enlace o código que te llegó.
4. Escribe tu nombre y acepta las condiciones.
5. Si te ofrece un plan de pago, **no compres nada**: el plan de trabajo lo vemos en la reunión.

**Listo cuando:** ves la pantalla de chat con tu cuenta.

### GitHub

1. Abre [github.com/signup](https://github.com/signup).
2. Escribe tu correo de trabajo y una contraseña: 15 caracteres, o 8 con un número y una minúscula.
3. Elige un usuario y tu país.
4. Haz clic en **Create account** y resuelve la verificación que aparece.
5. Copia el código que llega a tu correo. Si te ofrece planes, elige **Free**.
6. **Guarda tu usuario, correo y contraseña** en un lugar seguro. Los usaremos en la reunión.

**Listo cuando:** entras a GitHub y ves tu usuario arriba.

---

## Paso 3 · Tu laptop

### Libera 30 GB

- **Windows:** Configuración › Sistema › Almacenamiento
- **Mac:** Configuración del Sistema › General › Almacenamiento

Si te falta espacio, vacía la Papelera y Descargas, desinstala lo que no uses y mueve videos a la nube o a un disco externo.

**Lo mínimo:** Windows 10 versión 1809 o macOS 13, con 4 GB de RAM.

### Instala Claude

1. Abre [claude.com/download](https://claude.com/download) y haz clic en el botón de descarga.
2. **Windows:** abre el instalador y, si pide permiso, elige **Sí**.
3. **Mac:** abre el archivo y arrastra Claude a **Aplicaciones**.
4. Abre Claude e inicia sesión con tu correo de trabajo.

### Instala Claude Code desde la terminal

La terminal **ya viene en tu laptop**, no tienes que instalarla. Es una ventana donde pegas una instrucción y la laptop la ejecuta.

#### Mac

1. Presiona Comando + Espacio, escribe **Terminal** y presiona Enter.
2. Pega esta línea con Comando + V y presiona Enter:

```bash
curl -fsSL https://claude.ai/install.sh | bash
```

3. Espera sin cerrar: no muestra avance mientras descarga. Termina al decir `Claude Code successfully installed!`
4. Cierra Terminal, ábrela otra vez y comprueba:

```bash
claude --version
```

**Si dice `command not found: claude`,** pega esta línea, presiona Enter y prueba otra vez:

```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc; source ~/.zshrc
```

#### Windows

1. Presiona la tecla Windows, escribe **PowerShell** y presiona Enter. Elige la opción sin «(x86)». La línea debe empezar con `PS`.
2. Pega esta línea con Ctrl + V y presiona Enter:

```powershell
irm https://claude.ai/install.ps1 | iex
```

3. Espera sin cerrar: no muestra avance mientras descarga. Termina al decir `Claude Code successfully installed!`
4. Cierra PowerShell, ábrelo otra vez y comprueba:

```powershell
claude --version
```

**Si dice que `irm` no se reconoce,** abriste Símbolo del sistema: cierra y abre PowerShell.
**Si dice que `claude` no se reconoce,** cierra PowerShell, ábrelo otra vez y prueba de nuevo. Si sigue, pega estas dos líneas, una por una, y ábrelo otra vez:

```powershell
$currentPath = [Environment]::GetEnvironmentVariable('PATH', 'User')
[Environment]::SetEnvironmentVariable('PATH', "$currentPath;$env:USERPROFILE\.local\bin", 'User')
```

**Si dice `Could not create SSL/TLS secure channel`,** pega esta línea y vuelve a instalar:

```powershell
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
```

**Git es opcional, pero Anthropic lo recomienda en Windows:** [git-scm.com/downloads/win](https://git-scm.com/downloads/win). Acepta con Next en todas las pantallas.

**Listo cuando:** sale un número de versión. Si pide iniciar sesión o un plan, detente: lo hacemos en la reunión.

**Videos y guías:**

- Mac: [Gian Raineri](https://www.youtube.com/watch?v=1c_uBkIxNBw&t=47s), de 0:47 a 1:45. Detente cuando pida el login.
- Windows: [TrainingIT](https://www.youtube.com/watch?v=nKyAyBq-nB4), de 0:00 a 1:20. Copia el comando; no hace falta abrir como administrador.
- Guías oficiales: [terminal](https://code.claude.com/docs/es/terminal-guide) y [solución de problemas](https://code.claude.com/docs/es/troubleshoot-install).

---

## Paso 4 · Revisa que todo quedó bien

Este comando solo revisa: no instala ni cambia nada. Pégalo en la terminal y presiona Enter.

**Mac:**

```bash
curl -fsSL https://raw.githubusercontent.com/tamibot/prepara-tu-equipo/main/revisar.sh | bash
```

**Windows (PowerShell):**

```powershell
irm https://raw.githubusercontent.com/tamibot/prepara-tu-equipo/main/revisar.ps1 | iex
```

Corrige lo que salga como faltante y vuelve a pegarlo. Cuando todo esté bien, envía una captura al grupo.

---

## Paso 5 · La reunión

Trae laptop, celular, cargadores y las contraseñas de tus cuentas. No hagas esto antes; lo vemos uno por uno:

- **WhatsApp:** en WhatsApp Business, Ajustes › Dispositivos vinculados › Vincular un dispositivo, y escaneas un código QR.
- **Correo y archivos:** en Claude, Personalizar › Conectores › Microsoft 365 › Conectar, con tu cuenta profesional.

---

## Revisa tu lista

- [ ] WhatsApp Business con mi número de trabajo
- [ ] Cuenta de Claude con correo de trabajo
- [ ] Cuenta de GitHub creada
- [ ] 30 GB libres en la laptop
- [ ] App de Claude instalada y con sesión
- [ ] Sé abrir la terminal y pegar un comando
- [ ] `claude --version` muestra un número
- [ ] El comando de revisión sale todo bien
