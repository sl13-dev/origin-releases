<p align="center"><img src="logo.png" width="128" alt="Origin"></p>

# Origin

Descargas de la app Origin. Aquí solo están los instaladores; elige el de tu
sistema en la [última versión](https://github.com/sl13-dev/origin-releases/releases/latest).

| Sistema | Archivo |
|---|---|
| Windows | `reborn-desktop_…_windows-x64-setup.exe` |
| Mac con Apple Silicon (M1 o posterior) | `reborn-desktop_…_macos-arm64.dmg` |
| Mac con Intel | `reborn-desktop_…_macos-x64.dmg` |
| Linux x64 | `reborn-desktop_…_linux-x64.AppImage` o `.deb` |
| Linux ARM64 | `reborn-desktop_…_linux-arm64.AppImage` o `.deb` |

Los archivos `reborn-cli_…` son la versión de terminal.

**Servidor o NAS con Docker**: sigue la [guía de Docker](docker/README.md). La
imagen es `ghcr.io/sl13-dev/origin-worker`, para amd64 y arm64.

## Primer arranque

- **Windows**: si SmartScreen avisa, pulsa «Más información» → «Ejecutar de
  todas formas».
- **Mac**: arrastra Origin a Aplicaciones. Si macOS la bloquea, ve a Ajustes del
  Sistema → Privacidad y seguridad → «Abrir igualmente».

Los avisos salen porque los instaladores no llevan firma de Apple ni de
Microsoft. Para comprobar una descarga, compara su SHA-256 con el de
`SHA256SUMS.txt`, incluido en cada versión.

Para unirte necesitas un token de alta, que te da el administrador.

## Actualizaciones

La app avisa cuando hay una versión nueva. En Mac se descarga el `.dmg` y se
instala encima.
