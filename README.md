# Dashboard GEMESEG + Supabase (GitHub Pages)

Dashboard público de **solo lectura**. Los datos viven en Supabase y el administrador los actualiza subiendo Excel desde `admin.html`, sin descargar JSON.

## Archivos
| Archivo | Para qué sirve |
|---|---|
| `index.html` | Dashboard público (lee de Supabase) |
| `admin.html` | Panel de administración (login + subida de Excel) |
| `supabase-config.js` | URL y anon key de tu proyecto |
| `SUPABASE_SETUP.sql` | Tabla y políticas RLS |
| `.gitignore` | Excluye `admin.html` del repositorio (opcional) |

## Pasos
1. **Crear el proyecto en Supabase** (plan gratuito) en https://supabase.com.
2. **Ejecutar `SUPABASE_SETUP.sql`** en *SQL Editor* (crea la tabla `dashboard_data` y sus políticas).
3. **Crear el usuario administrador** en *Authentication > Users > Add user* (correo + contraseña).
   **Importante:** en *Authentication > Sign In / Providers > Email* desactiva **"Allow new users to sign up"**. Si no, cualquiera podría registrarse y la política `auth write` lo trataría como autenticado. Opcionalmente usa la política por correo que viene comentada en el SQL.
4. **Copiar URL y anon key** (*Project Settings > API*) en `supabase-config.js`.
5. **Publicar en GitHub Pages**: sube `index.html` y `supabase-config.js` (la imagen/logo ya va embebida; si añades una carpeta `assets`, súbela también). Activa Pages en *Settings > Pages*.
6. **Cargar datos**: abre `admin.html` (en local o en su URL), inicia sesión y sube cada Excel en su tarjeta (DAS2, Inventario, Ventas, Anual). Los visitantes de `index.html` verán los datos al recargar.

> Con `.gitignore` incluyendo `admin.html`, el panel no se publica: úsalo en local (`python -m http.server 8000` → http://localhost:8000/admin.html). Si prefieres publicarlo, borra esa línea; sigue protegido por el login. Ten en cuenta que el engranaje del dashboard apunta a `admin.html`, por lo que solo funcionará si está publicado.

## Probar en local
```bash
python -m http.server 8000
# Dashboard: http://localhost:8000/index.html
# Admin:     http://localhost:8000/admin.html
```
No abras los archivos con doble clic (`file://`): la sesión de Supabase y los scripts funcionan mejor desde un servidor local.

## Cómo funciona la seguridad
- La **anon key es pública** y va en el JS. No es un secreto; nunca uses la `service_role` key en el navegador.
- **RLS** (Row Level Security) decide qué puede hacer cada petición:
  - `select` abierto a todos → el visitante solo lee.
  - `insert/update/delete` solo con sesión (`auth.role() = 'authenticated'`). Sin login, Supabase rechaza la escritura aunque alguien llame a la API directamente.
- Por eso **debes desactivar el registro público**: la escritura se concede a *cualquier* usuario autenticado.
- El engranaje del `index.html` solo aparece si `SB.auth.getSession()` devuelve sesión; es solo comodidad, no seguridad.

## Formato guardado en `rows`
| id | Estructura (SheetJS) |
|---|---|
| `das2`, `anual` | Array de objetos: `sheet_to_json(ws, {defval:''})` |
| `inventario`, `ventas` | Array de arrays: `sheet_to_json(ws, {header:1, defval:''})` |
