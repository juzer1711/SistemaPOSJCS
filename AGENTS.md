# Colaboración en SistemaPOSJCS

## Alcance y forma de trabajo

- El usuario decide el orden, el producto y el alcance. Si pide diagnóstico o propuesta, no implementar hasta su aprobación; una aprobación existente permite ejecutar ese alcance sin volver a preguntar.
- Antes de cambiar, inspeccionar Git y el código relacionado. Conservar modificaciones previas, archivos nuevos y comportamiento existente. No usar reset ni restauraciones masivas como limpieza.
- El código es fuente de verdad. Revisar rutas, servicios, DTOs, validaciones y autorización antes de asumir contratos.
- Refactorizar por dominio. No migrar otros CRUD ni introducir funcionalidades solo por considerarlas una mejora.
- Reutilizar cuando exista repetición real; mantener campos, validaciones y reglas específicas dentro del dominio.
- Retirar legacy solo tras verificar referencias, consumidores indirectos y paridad funcional. No mantener dos implementaciones activas innecesarias.
- No incluir credenciales, JWT ni datos reales de autenticación en código, ejemplos, logs o documentación.

## Instrucciones por aplicación

- Cambios backend: leer [SistemaPOSJCS_backend/AGENTS.md](SistemaPOSJCS_backend/AGENTS.md) y su skill enlazada.
- Cambios frontend: leer [SistemaPOSJCS_frontend/AGENTS.md](SistemaPOSJCS_frontend/AGENTS.md) y su skill enlazada.
- Cambios de contrato: revisar ambas aplicaciones aunque solo una esté dentro del alcance de edición.
- Estado de la fase y pendientes: [README.md](README.md). La administración de Productos y Categorías ya está modularizada; el estado de implementación no implica validación integral contra servicios reales.

## Validación y comunicación

Explicar cambios de comportamiento y decisiones relevantes con lenguaje claro. Ejecutar comprobaciones pertinentes; diferenciar compilación, pruebas unitarias/HTTP simuladas, navegador simulado, SQL real y flujo real autenticado. No presentar resultados históricos como pruebas recién ejecutadas.

Para código frontend: npm.cmd run build. Para código backend: Maven Wrapper y pruebas afectadas; ampliar cuando el cambio lo justifique. Comprobar git diff --check. Un cambio solo documental requiere revisar exactitud, enlaces y diff; no obliga a recompilar aplicaciones.

## Git y migración

Usar commits por objetivo con Conventional Commits cuando se solicite registrar trabajo. No inventar un historial por fases que no pueda reconstruirse. No hacer commits, push, publicar PR o migrar archivos por una instrucción documental.

Las aplicaciones residen en repositorios hijos con directorios Git dentro del padre. Preservar esos metadatos y el origen V2; consultar [MIGRACION.md](MIGRACION.md) para el estado de la separación. No crear commits ni publicar sin solicitud.
