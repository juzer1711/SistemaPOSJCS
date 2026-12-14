# SistemaPOSJCS — Sistema POS

Sistema de punto de venta con backend Java 21 / Spring Boot 4.1.2, PostgreSQL 17 y frontend React 19 / Vite. La versión de cada dependencia se determina en los manifiestos del proyecto, no en esta descripción.

La refactorización es incremental y guiada por el usuario. Las aplicaciones están separadas en dos repositorios hijos dentro del repositorio padre. Consulta [MIGRACION.md](MIGRACION.md) para integridad, configuración local y estado de Git.

## Empezar

Para retomar el proyecto o documentar un cambio, consulta el [índice de documentación](docs/README.md).

- [Backend: requisitos, entorno, API y arquitectura](SistemaPOSJCS_backend/README.md).
- [Frontend: ejecución, arquitectura y permisos](SistemaPOSJCS_frontend/README.md).
- [Reglas de colaboración](AGENTS.md).
- [Instrucciones backend](SistemaPOSJCS_backend/AGENTS.md) e [instrucciones frontend](SistemaPOSJCS_frontend/AGENTS.md).

Desde cada carpeta, tras configurar su entorno:

```powershell
# Backend: terminal independiente, Docker Desktop activo
cd SistemaPOSJCS_backend
docker compose up -d
.\mvnw.cmd clean verify
.\mvnw.cmd spring-boot:run
```

```powershell
# Frontend: otra terminal desde la raíz del proyecto
cd SistemaPOSJCS_frontend
npm.cmd ci
npm.cmd run dev
```

El backend escucha en http://localhost:8080 y Vite solicita el puerto 3000. Comprueba el puerto efectivo si está ocupado y alinea CORS. La URL API del frontend incluye el prefijo /api. Las plantillas de entorno están en cada aplicación; no sobrescribas archivos locales existentes.

## Estado al 24 de noviembre de 2026

| Área | Estado comprobado en código |
| --- | --- |
| Empresa y entrada inicial | Backend y frontend por dominio; registro inicial conservado y perfil único con consulta, actualización y logo. Lectura pública para personalización; formulario bajo CONSULTA y escrituras bajo ACTUALIZACION EMPRESA. |
| Autenticación | Login, identidad, logout y JWT Bearer; sesión frontend en sessionStorage. Sin autorización basada en roles. |
| Layout y dashboard administrador | Modularizados; configuración de navegación compartida. |
| Módulos | CRUD frontend de alta/edición, búsqueda/paginación/orden del servidor, disponibilidad del código y modal de información. Sin eliminar en UI; código inmutable. |
| Reglas | Matriz usuario-módulo con guardado inmediato por casilla, selectores y permisos propios. |
| Usuarios | CRUD refactorizado con base compartida, filtros/orden/paginación del servidor, contraseña opcional al editar, documento inmutable, confirmación de estado y exportaciones. |
| Productos | Backend y frontend por dominio con códigos alternativos, catálogo tributario, filtros, permisos, estado, mínimo y exportaciones. El POS usa su selector de venta. La aplicación tributaria en Ventas queda pendiente. |
| Categorías | Backend y frontend por dominio para crear, consultar, buscar y renombrar. Usa permisos PRODUCTOS y permite gestionar categorías desde un borrador de Producto. |
| Caja, Ventas y POS | Caja y Ventas residen en sus dominios backend. El frontend separa administración de Caja, administración de Ventas y POS. El [mapa de traslado](REFACTOR-CAJA-VENTAS.md) identifica sus consumidores y puntos de compatibilidad. |
| Resto | Inventario, reportes, auditoría y dashboard cajero conservan implementaciones pendientes de refactorizar. Clientes ya tiene migración backend y contrato de consumidor final; la integración frontend queda pendiente. |

La protección fina frontend se aplica a MODULOS, REGLAS, USUARIOS, PRODUCTOS (incluidas Categorías) y al formulario EMPRESA. El backend aplica autorización dinámica a esos dominios y a escrituras de empresa; GET /api/empresa sigue siendo público para personalización. El resto requiere autenticación pero no debe considerarse completamente adaptado a las reglas.

El refactor de empresa verificó 40 pruebas backend unitarias/HTTP simuladas, cinco pruebas frontend de validación/payload y build frontend. El navegador utilizó una API simulada para consulta, guardado, logo, permisos, errores, registro inicial y responsive. No acredita un flujo integral con JWT, PostgreSQL y Cloudinary reales ni una prueba real de concurrencia SQL.

La última verificación de la fase de usuarios (3 de noviembre) registró 57 pruebas backend sin fallos, incluida una prueba PostgreSQL real con 520 usuarios sintéticos en un esquema aislado, build frontend y comprobación de whitespace. Las pruebas de interfaz utilizaron una API simulada. Esto no acredita un flujo integral con JWT, permisos y servicios reales; repetir las verificaciones pertinentes tras cambios de código.

## Organización del repositorio

- SistemaPOSJCS_backend/: aplicación Maven, pruebas, SQL y PostgreSQL local.
- SistemaPOSJCS_frontend/: aplicación npm/Vite, recursos y configuración.
- Las skills técnicas están dentro de cada aplicación en .cursorrules/; sus AGENTS enlazan su ubicación real.
- Los resultados target/, dist/ y las dependencias node_modules/ se regeneran; no se versionan.
- No eliminar documentación, pruebas o instrucciones solo porque no intervienen en la ejecución.

## Trabajo y control de versiones

Trabajar por alcance aprobado, con commits coherentes y verificables. Usar Conventional Commits: feat, fix, refactor, perf, docs, test, build, ci y chore según el cambio. Ramas cortas por objetivo y pull request hacia main; no crear commits, pushes, repositorios o restauraciones por la mera existencia de este documento.

Referencias: [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/) y [GitHub Flow](https://docs.github.com/en/get-started/using-github/github-flow).

## Separación de repositorios

Los repositorios hijos conservan sus metadatos Git y remotos originales. El origen V2 permanece intacto como respaldo del worktree. Ambos hijos tienen historial y el padre aún no tiene commits ni gitlinks registrados. No borrar el Git padre, del que dependen sus directorios Git.

Consulta [MIGRACION.md](MIGRACION.md) antes de configurar el entorno o publicar los repositorios.
