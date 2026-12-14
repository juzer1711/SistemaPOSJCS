# Separación de SistemaPOSJCSV2

Fecha: 6 de noviembre de 2026.

## Contenido y preservación

Se copió el estado actual del worktree de V2, incluidos archivos nuevos sin commit y respetando las eliminaciones presentes. No se reconstruyó desde HEAD, porque habría perdido la refactorización sin registrar. La copia inicial verificó 332 archivos mediante SHA-256.

| Origen | Destino |
| --- | --- |
| Raíz de V2 | Este repositorio padre |
| backend/ | [SistemaPOSJCS_backend/](SistemaPOSJCS_backend/) |
| frontend/ | [SistemaPOSJCS_frontend/](SistemaPOSJCS_frontend/) |

V2 permanece completo e intacto como respaldo del worktree y su historial. SistemaPOSJCSDemo no se modificó. No se copiaron metadatos Git del origen, dependencias, compilados, secretos, respaldos de base de datos ni datos locales. Las plantillas de entorno sí se conservaron. El script [migrate-v2.ps1](scripts/migrate-v2.ps1) documenta la copia: se detiene si encuentra archivos de destino existentes y no debe repetirse sobre esta migración.

## Repositorios y publicación pendiente

Los tres repositorios ya existían, con sus remotos originales, y ninguno tenía commits. Se conservaron los archivos `.git` de los hijos, que apuntan a directorios bajo `.git/modules/` del padre. No borrar el Git padre ni mover los hijos por separado sin convertir antes sus metadatos.

[.gitmodules](.gitmodules) declara las rutas y remotos. En la revisión del 19 de noviembre de 2026, el padre seguía sin commits ni gitlinks registrados. Los hijos ya tenían historial en main: HEAD de backend en 9e6492d y de frontend en 9ee19d4. El refactor del catálogo incluye cambios locales sin commit. Esta revisión no creó commits, no consultó el estado actual de los remotos y no cambió referencias de submódulos.

## Ajustes de integración

- Se actualizaron las rutas y el estado de separación en [README.md](README.md) y [AGENTS.md](AGENTS.md).
- La configuración local de VS Code ejecuta Java desde la nueva carpeta backend y busca allí su entorno.
- El frontend ignora archivos de entorno y `dist/` también al trabajar directamente en su repositorio.
- Docker Compose fija `name: backend`, que conserva el nombre predeterminado del proyecto anterior y su volumen `backend_postgres_data`. Si la instalación anterior usaba `-p` o `COMPOSE_PROJECT_NAME`, conservar ese valor explícito también aquí. No se arrancaron contenedores ni se modificaron volúmenes durante la copia.
- El código de las aplicaciones, manifiestos y lockfile se conservaron sin cambios.

## Configuración local antes de arrancar

Los archivos `.env` con credenciales permanecen en V2. Configurar un entorno local en cada hijo a partir de su `.env.example`, o trasladar privadamente la configuración existente según la instalación. No versionar credenciales. El backend requiere sus variables de PostgreSQL, JWT y servicios habilitados; el frontend necesita `VITE_API_URL` al generar un bundle de producción. Para desarrollo local, la plantilla apunta a `http://localhost:8080/api`.

Antes de arrancar Docker, comprobar qué proyecto y volumen usa la instalación anterior. No ejecutar simultáneamente los backends antiguo y nuevo sobre los mismos puertos. No ejecutar `down -v`.

Los comandos de ejecución y requisitos están en los README de cada aplicación. La preservación de archivos y las compilaciones no acreditan por sí solas un flujo autenticado completo ni una migración de datos.

## Validación histórica de la copia inicial

- La comparación final de 332 archivos no encontró cambios imprevistos: solo difieren seis archivos de integración previstos (README y AGENTS del padre, ignore del padre y frontend, configuración de lanzamiento local y Compose). El código Java/React, recursos, pruebas, manifiestos y lockfile coinciden con V2.
- Maven Wrapper ejecutado con JDK 21: compilaron 136 fuentes de aplicación y 22 fuentes de prueba. `verify` ejecutó 77 pruebas: 75 aprobadas, una omitida (PostgreSQL opcional) y un error en `contextLoads`, porque no está configurada `DB_URL`. Por ello `verify` completo no está aprobado; falta configurar el entorno y verificar contra servicios reales.
- `npm ci` terminó correctamente con el lockfile original (597 paquetes). Mostró advertencias de dependencias ya existentes sobre React 19 y react-spring/zdog.
- `npm run build` frontend aprobado con `VITE_API_URL=http://localhost:8080/api` como valor de verificación: 13 553 módulos transformados. Vite advierte un bundle grande; esa optimización queda fuera del traslado. No se probó el navegador ni el flujo HTTP autenticado contra el backend real.
- `docker compose ... config --quiet` validó la sintaxis con la plantilla de entorno; no acredita conexión a Docker/PostgreSQL ni valores operativos. El cliente advirtió acceso restringido a su configuración local de Docker.
- Las comprobaciones de whitespace sobre los archivos modificados/nuevos no encontraron errores. Se verificó que los hijos ignoran entornos locales y resultados de compilación.
