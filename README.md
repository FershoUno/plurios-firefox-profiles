# plurios-firefox-profiles

Genera el paquete Debian (`.deb`) con la personalización de perfiles de Firefox para PluriOS, a partir de `ParrotSec/parrot-interface` (solo componente `browser`).

## Requisitos

- Git
- Docker o Podman (funcional sin `sudo`)
- Bash y utilidades básicas del sistema (`id`, `date`, `sed`, `mktemp`)

Las dependencias de construcción del paquete (`dpkg-dev`, `fakeroot`, `jq`, `git`, `ca-certificates`, etc.) se instalan dentro de la imagen de contenedor, no en el host.

## Construcción

Desde la raíz del repositorio:

```bash
./build
```

El script:

1. Detecta automáticamente un motor disponible (prioriza Docker; si no, usa Podman).
2. Construye la imagen `plurios-firefox-profiles-builder:ubuntu-24.04` si no existe (base `ubuntu:24.04`).
3. Ejecuta el proceso original de construcción dentro del contenedor.
4. Deja el paquete `.deb` generado directamente en la raíz del repositorio.

Ejemplo de salida:

```text
./plurios-firefox-profiles_1.1.0_all.deb
```

### Selección manual del motor

```bash
./build --engine docker
./build --engine podman
```

### Ayuda

```bash
./build --help
```

## Notas

- El proceso de build clona `https://github.com/ParrotSec/parrot-interface.git` (requiere red), igual que el proceso original.
- El empaquetado se realiza con `fakeroot dpkg-deb` dentro del contenedor.
- No se usa `sudo` ni se instalan dependencias de build en el host.
- El contenedor temporal se elimina al finalizar (también ante interrupción).

## Limpieza manual (opcional)

```bash
# Eliminar la imagen local del builder
docker image rm plurios-firefox-profiles-builder:ubuntu-24.04
# o
podman image rm plurios-firefox-profiles-builder:ubuntu-24.04
```

No se eliminan contenedores/imágenes ajenos al proyecto.

## Solución de problemas

- **Docker/Podman no detectado**: verifica `docker info` o `podman info` sin `sudo`.
- **Permisos en Podman rootless**: el script usa `--userns=keep-id`; asegúrate de tener subuid/subgid configurados.
- **SELinux**: en modo enforcing se monta la salida con etiqueta de volumen (`:Z`/`:z`) para permitir escritura del `.deb`.
- **Fallo de red**: el build necesita acceso a GitHub para clonar `parrot-interface`.
