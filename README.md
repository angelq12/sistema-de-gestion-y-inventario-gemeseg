# ADASMEG Loja – Dashboard (modo solo lectura)

El sitio público (`index.html`) solo **visualiza** datos. Los datos se leen de `data/*.json`
al abrir la página. No hay backend ni subida de archivos.

```
/
├── index.html      ← sitio público
├── admin.html      ← herramienta LOCAL (no subir al repo)
├── README.md
└── data/
    ├── das2.json        (facturas DAS2)
    ├── inventario.json  (inventario)
    ├── ventas.json      (ventas)
    └── anual.json       (crecimiento anual de servicios)
```

## Cómo actualizar los datos

1. Abre `admin.html` **localmente** (doble clic en tu computador).
2. Sube cada Excel en su tarjeta (DAS2, Inventario, Ventas, Anual). Revisa el mensaje de estado
   (filas leídas / advertencias de columnas).
3. Pulsa **Descargar todos los JSON** (o descarga uno por uno).
4. Reemplaza el contenido de la carpeta `data/` del repositorio con los JSON descargados.
5. `git add data/ && git commit -m "Actualiza datos" && git push` → GitHub Pages publica los cambios.

## Notas

- **Prueba local:** `fetch` no funciona con `file://`. Para ver `index.html` con datos en tu PC usa un
  servidor local, por ejemplo `python -m http.server 8000` y abre `http://localhost:8000`.
- **Formato de los JSON** (idéntico a lo que SheetJS producía en el navegador):
  - `das2.json` y `anual.json`: array de **objetos** (una clave por columna del Excel).
  - `inventario.json` y `ventas.json`: array de **arrays** (filas crudas, `header: 1`), porque la
    lógica existente detecta las cabeceras y bloques mensuales dentro de la hoja.
- Si un JSON falta o falla, la consola muestra un `warning` y esa sección queda en "Sin datos disponibles".
- `admin.html` está marcado como herramienta local. No lo enlaces desde `index.html`; para no
  publicarlo por accidente, añádelo a `.gitignore`.
- Rutas relativas (`data/...`): funcionan bajo cualquier subpath de GitHub Pages.
