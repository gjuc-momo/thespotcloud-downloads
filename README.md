# TheSpotCloud para tu servidor

Instala el panel de TheSpotCloud en un VPS, una computadora Linux x86-64 o un equipo ARM64. La descarga es pública. El panel y sus datos quedan en tu servidor.

## Instalar

En la terminal del **servidor Linux** ejecuta:

```sh
curl -fsSL https://raw.githubusercontent.com/gjuc-momo/thespotcloud-downloads/main/install.sh | sh
```

Necesitas `curl`, `tar`, `sha256sum` y una cuenta que pueda usar `sudo` o root. El instalador elige la arquitectura, verifica el paquete y arranca el panel con su proxy Caddy. Si falta Docker Engine, te preguntará antes de instalarlo. Con una instalación previa de Docker, comprueba que `docker compose version` funcione.

1. Abre en el navegador la dirección que aparece al terminar: el panel responde en el puerto `80` (su puerto `8000` solo escucha dentro del servidor).
2. Crea la primera cuenta de administrador durante los primeros 15 minutos. Si ya expiró la ventana, ejecuta `cd /opt/thespotcloud && sudo docker compose restart panel`.
3. Crea tu primer proyecto. Para servir aplicaciones en Internet con HTTPS, dirige tu dominio al servidor y permite el tráfico en los puertos `80` y `443`.

## Descarga manual

En [Versiones](https://github.com/gjuc-momo/thespotcloud-downloads/releases) encontrarás el instalador y los paquetes por arquitectura. En Intel o AMD elige `thespotcloud-linux-amd64.tar.gz`. En Raspberry Pi con Linux de 64 bits o VPS ARM elige `thespotcloud-linux-arm64.tar.gz`.

Cada versión estable de TheSpotCloud llega aquí sola y el comando de arriba instala la última. Las versiones candidatas aparecen como preliminares.
