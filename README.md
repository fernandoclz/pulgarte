# EasyPaint

Aplicación de dibujo para pantallas táctiles en Linux. El grosor del trazo
sigue a lo fuerte que apoyas el dedo.

La mayoría de las pantallas táctiles de portátil no miden presión, pero sí el
**tamaño del contacto**: al apretar más, la yema se aplasta y ocupa más área.
EasyPaint aprende el rango de tu dedo (aprieta un par de veces fuerte y suave) y
lo usa como presión. Con un lápiz activo usa la presión real, y si el navegador
no entrega el tamaño del contacto, el grosor depende de la velocidad.

## Funciones

- Paleta de colores y selector libre, goma y grosor máximo regulable
- Modo de grosor: automático, tamaño del dedo, velocidad o fijo
- Medidor en vivo del valor de contacto y de su fuente
- Multitáctil: varios dedos dibujan a la vez
- Deshacer y rehacer (Ctrl+Z, Ctrl+Shift+Z), borrar todo, copiar imagen
- El dibujo se guarda solo entre sesiones

## Instalación

Descarga el paquete de tu distribución o constrúyelo tú (ver abajo).

```sh
# Fedora / RHEL
sudo dnf install ./dist/easypaint-1.0-1.*.noarch.rpm
# Debian / Ubuntu
sudo apt install ./dist/easypaint_1.0-1_all.deb
```

Después ábrelo desde el menú de aplicaciones o con `easypaint`.

Necesita un navegador basado en Chromium (Brave, Chrome, Chromium o Edge):
EasyPaint se abre como ventana de aplicación sin barras. Si no hay ninguno, se
abre en Firefox.

## Construir los paquetes

```sh
./build-rpm.sh   # necesita rpm-build
./build-deb.sh   # usa dpkg-deb si existe; si no, ar y tar
```

Los paquetes quedan en `dist/`.

## Estructura

| Ruta | Qué es |
|---|---|
| `src/index.html` | La aplicación (HTML, CSS y JS en un solo archivo) |
| `src/easypaint` | Lanzador: busca un navegador Chromium y abre la app |
| `src/easypaint.desktop` | Entrada del menú de aplicaciones |
| `src/easypaint.svg` | Icono |
| `packaging/rpm/easypaint.spec` | Receta del RPM; su `Version` y `Release` mandan también en el .deb |
| `packaging/deb/control` | Plantilla de control del .deb |

## Licencia

MIT
