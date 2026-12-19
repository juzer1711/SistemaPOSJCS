# Matriz de línea base de SistemaPOSJCS

Fecha de revisión 15 de diciembre de 2026.

## Alcance y referencias

Revisión estática inicial del contenido publicado en GitHub. Incluye inventario de estructura, documentación y pruebas presentes, con lectura puntual de Clientes, Ventas, API HTTP frontend y configuración. No se ejecutaron aplicaciones, pruebas ni consultas SQL en esta revisión. No se inspeccionaron cambios locales sin publicar.

| Repositorio | Revisión consultada |
| --- | --- |
| [Padre](https://github.com/juzer1711/SistemaPOSJCS) | b77085e19359f37e289969b3faaaab1d5f4577cd |
| [Backend](https://github.com/juzer1711/SistemaPOSJCS_backend) | 882ef36747598c5e6983772f23f124a04068bf18 |
| [Frontend](https://github.com/juzer1711/SistemaPOSJCS_frontend) | 500f0f45a60de7eea393cb131fd0d0294caade37 |

Las referencias de los hijos coinciden con los gitlinks del padre y con main de los hijos al consultar GitHub. Esto no acredita el estado de una instalación local.

## Matriz

Los estados de organización se basan en estructura y documentación. La presencia de pruebas no acredita su resultado actual. Las prioridades son propuestas para revisar con el responsable del producto.

| Dominio | Organización observada | Evidencia de pruebas en repositorio | Riesgo o pendiente por verificar | Prioridad propuesta |
| --- | --- | --- | --- | --- |
| Autenticación | Backend y frontend modulares | AuthControllerTest, AuthServiceTest, JwtTokenRevocationServiceTest | Sesión, expiración y revocación en recorrido real | Alta |
| Autorización | Backend modular, contexto y guardas frontend | AutorizacionInterceptorTest, AutorizacionPostgresTest, AutorizacionServiceTest | Verificar denegación por acción en endpoints y entorno real | Alta |
| Empresa | Backend y frontend modulares | EmpresaHttpTest, EmpresaServiceTest, empresa.test.js | Validar perfil y logo con servicios configurados | Media |
| Módulos | Backend y frontend modulares | ModuloServiceTest, ModuloRequestValidationTest | Código inmutable y permisos de escritura | Media |
| Reglas | Backend y frontend modulares | ReglaServiceTest, ReglasHttpTest | Cambios concurrentes y revocación propia | Alta |
| Usuarios | Backend y frontend modulares | UsuarioServiceTest, UsuarioHttpTest, UsuarioRepositoryPostgresTest | Contraseña opcional, estado y exportaciones con permisos | Alta |
| Productos | Backend y frontend modulares | ProductoServiceTest, ProductoHttpPostgresTest, productos.test.js | Precio, IVA, stock y selector POS | Alta |
| Categorías | Backend y frontend modulares | CategoriaServiceTest, CategoriaHttpTest | Unicidad según migración y edición desde producto | Media |
| Clientes | Servicios y controladores modulares; entidad backend en model compartido | clientes.test.js; prueba de contrato de venta en RegistrarVentaRequestTest | Validar identificación, cliente activo y consumidor final | Alta |
| Caja | Backend y frontend modulares | pos-cierre.playwright.js figura en frontend | Cierre, diferencia, ajuste y concurrencia con ventas | Alta |
| Ventas | Backend y frontend modulares | RegistrarVentaRequestTest | Verificar atomicidad con inventario y caja; servicio depende de varios dominios | Alta |
| POS | Módulo frontend que integra Caja, Ventas y Productos | pos-cierre.playwright.js | Recorrido autenticado completo y errores de cobro | Alta |
| Inventario | Implementación backend compartida; consumidores legacy | Sin suite específica identificada por nombre en el árbol revisado | Consistencia de existencias, consumidores y permisos | Alta |
| Reportes y exportaciones | Servicios compartidos y exportaciones por dominio | Pruebas de exportación de usuarios y productos | Revisar permisos, filtros y volumen por reporte | Media |
| Auditoría | Servicio y controlador compartidos | Sin suite específica identificada por nombre en el árbol revisado | Trazabilidad y ausencia de datos sensibles | Alta |
| Dashboard | Frontend modular de layout y dashboard; dashboard cajero pendiente según README | Sin suite específica identificada por nombre en el árbol revisado | Validar indicadores y acceso | Media |
| Asistente | Controlador y servicios compartidos | GeminiIntentClassifierClientTest | Alcance funcional y permisos de consultas por revisar | Media |

## Herramientas y uso

| Herramienta | Uso |
| --- | --- |
| Git y GitHub | Fijar revisiones, trabajar en ramas y revisar diferencias de padre e hijos |
| Markdown y Mermaid | Mantener fichas, arquitectura, decisiones y diagramas versionados |
| Maven Wrapper y JUnit/Mockito | Compilar backend y ejecutar pruebas de servicio y HTTP |
| PostgreSQL y SQL de inspección | Verificar restricciones y migraciones en una base de prueba autorizada |
| npm y Vite | Instalar desde lockfile y compilar frontend |
| Node test y Playwright | Ejecutar pruebas existentes de lógica y navegador según configuración |
| Registro PSP | Estimar y registrar tiempo por fase, defectos y mejoras en cada cambio |

## Verificación pendiente

1. Confirmar estado Git y revisiones locales de los tres repositorios.
2. Ejecutar Maven Wrapper con Java 21 y configuración de pruebas aislada. Registrar resultados, omisiones y errores.
3. Ejecutar build frontend y pruebas Node existentes. Preparar navegador según las instrucciones de cada prueba.
4. Verificar migraciones y ejecutar flujos autenticados con PostgreSQL de prueba. Evitar datos de producción.
5. Revisar cada dominio de alto riesgo con criterios de aceptación y evidencias reproducibles.

## Límites de la evidencia

El [README raíz](../README.md) y las fichas existentes describen pruebas históricas en diferentes entornos. No se consideran ejecuciones nuevas. El [MER](datos/mer.md) describe un esquema parcial contrastado históricamente con una base local. El estado de las migraciones de cada instalación requiere verificación propia.

## Próximo cambio

Comenzar por autenticación y autorización. Levantar contratos, permisos y casos negativos antes de modificar código. Usar la [plantilla de cambio](proceso/plantilla-cambio.md) y registrar resultados por entorno. Actualizar esta matriz cuando exista evidencia nueva.

## Ejecución local — 15 de diciembre de 2026

Padre `b77085e`, backend `882ef36` y frontend `500f0f4`, todos en `main` y alineados con sus referencias locales de seguimiento (sin consultar remotos de nuevo). Hijos limpios; en el padre ya estaban sin seguimiento esta matriz y `.playwright-mcp/`.

| Comando o prueba | Resultado observado |
| --- | --- |
| `java -version`, `mvn -v`, `node -v` | Java 21.0.10, Maven 3.9.11 y Node 22.19.0. |
| Backend: `.\mvnw.cmd "-Dtest=*,!SistemaposjcsApplicationTests,!*PostgresTest" test` | Bloqueado antes de ejecutar pruebas: `NullArray` y `Cannot start maven from wrapper`. |
| Backend: `mvn -o "-Dtest=*,!SistemaposjcsApplicationTests,!*PostgresTest" test` | Bloqueado antes de ejecutar pruebas: POM padre de Spring Boot 4.1.2 no disponible para la resolución offline. |
| Backend: `mvn "-Dtest=*,!SistemaposjcsApplicationTests,!*PostgresTest" test` | 165 aprobadas, 0 fallidas, 0 errores, 0 omitidas por Surefire. Selección con variables de PostgreSQL de pruebas vacías, destino JDBC no operativo y DDL e inicialización SQL deshabilitados. |
| Frontend: `node --test tests/*.test.js` | 18 aprobadas, 0 fallidas, 0 omitidas. |
| Frontend: `npm.cmd run build` | Aprobado; aviso de chunks mayores de 500 kB. |
| Frontend: `npm.cmd run dev -- --host 127.0.0.1 --port 3000 --strictPort` y [prueba Playwright de cierre](../SistemaPOSJCS_frontend/tests/pos-cierre.playwright.js) | Primer intento bloqueado por `ERR_CONNECTION_REFUSED`. Reintento con Vite: aprobado con API simulada. Verificó cierre rechazado y exitoso, importe final en pantalla e impresión, navegación y pantalla de caja cerrada. |

**Excluidas por seguridad (5 clases, fuera del total de Surefire):** arranque integral `SistemaposjcsApplicationTests` y las cuatro clases `*PostgresTest` de autorización, usuarios y productos. El arranque usa la configuración de aplicación, que normalmente habilita DDL; las pruebas PostgreSQL crean esquemas, aplican scripts o escriben datos. No se conectó a bases ni se ejecutaron migraciones.

### Cobertura por comportamiento

- **Autenticación (7 pruebas directas aprobadas):** respuesta de login con token, entrega del Bearer a revocación en logout, rechazo de usuario inexistente, inactivo o contraseña incorrecta, limpieza de revocaciones expiradas y no duplicación. Esto no demuestra la aceptación y el rechazo de un JWT real a través de todo el filtro HTTP.
- **Autorización (12 directas y 6 de Reglas HTTP aprobadas):** identidad autenticada, denegación por ausencia de regla o identidad, elección de acción por método o anotación, `403` sin concesión, independencia de acciones específicas y prioridad del catálogo sobre legacy. Reglas verifica además `401` para permisos propios sin sesión y autorrevocación en HTTP simulado. Node añade tres pruebas del modelo de casillas.
- **Corrección del inventario:** `ProductoHttpPostgresTest` también prueba Caja–Venta: cierre, ajustes, rechazos en caja cerrada y concurrencia; no se ejecutó en esta línea base.

**Siguiente paso:** ejecutar las integraciones en PostgreSQL descartable con cuentas sintéticas, una con las acciones bajo prueba y otra sin ellas. Comprobar login y sesión real, JWT expirado y revocado, diferencia entre `401` y `403`, persistencia y revocación de permisos y migraciones repetibles. Después validar Clientes y Caja–Venta–POS de extremo a extremo. No usar cuentas reales ni la base instalada para esta fase.

## Autenticación y autorización con PostgreSQL descartable — 15 de diciembre de 2026

- `docker run` inició `postgres:17-alpine` con `--rm`, datos en `tmpfs`, base `posjcs_auth_qa_261215` y puerto exclusivo `127.0.0.1:55437`. No se montaron volúmenes existentes.
- `mvn "-Dtest=*PostgresTest,SistemaposjcsApplicationTests" test` con `POS_TEST_DB_*` y datasource fijados al destino QA: **5 aprobadas, 0 fallidas, 0 errores, 0 omitidas**. Incluye concurrencia y repetición de autorización, usuarios, catálogo/Caja–Venta con JWT real, repositorio Productos y arranque integral.
- `mvn spring-boot:run` inició el backend QA en `127.0.0.1:58087`, con importación de entorno local reemplazada y JWT de 15 segundos. Tras confirmar el destino con `current_database()`, se sembraron cuatro usuarios sintéticos (administrador de reglas, lector, sin permisos e inactivo). Se aplicaron con `docker cp` y `psql -X -v ON_ERROR_STOP=1 -f`: autorización, etiquetas UTF-8, empresa, productos, categorías, caja y clientes/ventas. Todos terminaron correctamente.

| Solicitud HTTP real mediante `Invoke-WebRequest` | Resultado |
| --- | --- |
| `POST /api/auth/login` | Activos: `200`; contraseña incorrecta e inactivo: `401`. |
| `GET /api/auth/me` | `200` con identidad propia para JWT válido; `401` sin JWT o después de expirar. |
| `POST /api/auth/logout` y reutilización | Logout `200`; el mismo JWT devolvió `401` al consultar identidad. |
| `GET /api/auth/permisos` | `200` con concesión propia de consulta. `usuarioId` ajeno en identidad o permisos devuelve `400` por parámetro no admitido. |
| `GET /api/productos/search` y `/api/productos/opciones/crear` | Consulta `200` con permiso y `403` sin él. Las opciones de alta devolvieron `403` al lector. PostgreSQL confirmó `CONSULTA=true` e `INSERCION=false`. |
| `GET /api/users/{id}` | `403` al solicitar otro usuario sin `USUARIOS.CONSULTA`. |

**Diagnóstico de la ejecución:** el primer sembrado se detuvo porque el backend todavía no había creado las tablas. Dos expectativas iniciales se corrigieron tras comprobar el contrato: `/auth/me?usuarioId=…` responde `400` y `/api/usuarios/{id}` no es la ruta del controlador (`404`); la ruta real es `/api/users/{id}`. No se reprodujo un fallo de aplicación.

**Pendiente:** validación autenticada en navegador, recorrido de Clientes con consumidor final y venta identificada, y pruebas de cambios de permisos durante una sesión en la UI. Las comprobaciones se hicieron con cuentas sintéticas y sin tocar bases existentes.

## Navegador con API real — Autenticación y autorización

Playwright abrió un contexto nuevo contra Vite en `127.0.0.1:53001`, apuntando a Spring Boot en `127.0.0.1:58088/api`. Docker ejecutó PostgreSQL 17 con datos en `tmpfs`, base `posjcs_ui_qa` en `127.0.0.1:55438` y sin volúmenes existentes. Se sembraron dos cuentas sintéticas y se aplicó la migración de acciones. Las concesiones se cambiaron con `PATCH /api/reglas/permisos`, autenticado como operador de reglas; no se simularon respuestas HTTP.

| Comportamiento | Resultado observado |
| --- | --- |
| `PermissionGuard` y ruta directa | Sin sesión redirigió a login; después de login real, el lector sin `MODULOS.CONSULTA` vio la advertencia de acceso denegado. |
| `PermissionsContext` al recuperar foco | Concesión y revocación por API devolvieron `204`. Tras emitir el evento de foco del navegador, `/auth/permisos` devolvió `200` y la pantalla se habilitó o bloqueó sin volver a iniciar sesión. |
| `403` durante la sesión | Se revocó consulta sin emitir foco; una búsqueda de módulos recibió `403`. El interceptor volvió a consultar permisos, la guarda bloqueó la pantalla y el token permaneció en la sesión. |
| `401` durante la sesión | Se revocó el JWT mediante logout real por API. Al refrescar permisos desde la pestaña, recibió `401`, eliminó el token de `sessionStorage` y redirigió a login. |

Primeros intentos del guion: tiempo de carga inicial de Vite y `400` por enviar `concedida` en vez de `valor`; el recorrido corregido pasó. No son defectos reproducidos de la aplicación. No se verificó actualización espontánea sin foco ni petición, el manejo de un fallo de red al consultar permisos ni la edición mediante casillas de la matriz en esta ejecución.

No se modificó código. Ventas, Caja, Inventario y el recorrido funcional de Clientes quedan fuera de esta fase. Que Ventas esté organizado por módulo no acredita un refactor funcional terminado ni paridad completa.

### Cierre de los pendientes: casillas y recuperación de red

Playwright conectó dos contextos independientes al frontend Vite (`127.0.0.1:53002`) y al backend real (`127.0.0.1:58089/api`). PostgreSQL 17 descartable usó `posjcs_reglas_qa` en el puerto `55439`, datos en `tmpfs`, dos cuentas sintéticas y la migración de autorización. No se usaron bases ni cuentas existentes.

1. El lector sin `MODULOS.CONSULTA` recibió la advertencia de la guarda. El administrador seleccionó al lector y el módulo MODULOS en Gestión de reglas, y marcó «Consultar». El PATCH real devolvió `204`. Al refrescar permisos mediante el evento de foco, el lector obtuvo acceso sin iniciar sesión de nuevo.
2. Desmarcar la misma casilla devolvió `204`. Al refrescar permisos volvió la advertencia y la pantalla quedó bloqueada. Se concedió otra vez mediante la casilla para preparar la prueba de red.
3. Playwright abortó exclusivamente `GET /api/auth/permisos` en el contexto del lector. La guarda ocultó el contenido protegido, mostró «No fue posible consultar tus permisos» y conservó la sesión.
4. Al quitar la intercepción y pulsar «Reintentar», la consulta devolvió `200` y la pantalla se restauró sin otro login.

Ambos pendientes quedaron verificados. No se reprodujo un defecto en estos escenarios ni se modificó código. Ventas, Caja e Inventario quedaron fuera de alcance.

## Fase Clientes — diagnóstico y HTTP con PostgreSQL descartable

Entorno: Docker PostgreSQL 17 con `tmpfs`, base `posjcs_clientes_qa` en `127.0.0.1:55440`, y backend mediante `mvn spring-boot:run` en `58090`, con datasource explícito y sin importar el entorno local. Se aplicaron con `psql -X -v ON_ERROR_STOP=1` los scripts de autorización, productos, categorías, caja y clientes/ventas. Se usaron un operador sintético y un usuario con solo permiso de selector. La caja y el producto con existencias fueron fixtures para verificar únicamente la asociación del comprador.

### Contrato e interfaz existentes

- [ClienteController](../SistemaPOSJCS_backend/src/main/java/com/sistemaposjcs/sistemaposjcs/modules/clientes/controller/ClienteController.java): listas activa, inactiva y filtrada, detalle, alta, edición, baja lógica/reactivación y selector paginado. Acciones: consulta, inserción, actualización, reporte y consulta del selector, independientes. No hay endpoint de alta rápida POS.
- [ClienteService](../SistemaPOSJCS_backend/src/main/java/com/sistemaposjcs/sistemaposjcs/modules/clientes/service/ClienteService.java) valida DV de empresa y duplicados exactos; [migración](../SistemaPOSJCS_backend/sql/clientes-ventas-v1.sql) añade unicidad por tipo+número y admite venta sin FK de cliente solo para consumidor final. Se observó auditoría de altas, edición y cambios de estado.
- [Frontend Clientes](../SistemaPOSJCS_frontend/src/modules/clientes/) integra filtros y paginación del servidor, formulario, confirmación de estado y exportaciones. El selector POS consume solo el DTO reducido. El DV aparece antes del número base, que está en Contacto; esta organización ya había generado confusión. La presente fase no repitió el flujo visual autenticado.

### Evidencia nueva

| Caso (HTTP autenticado) | Resultado |
| --- | --- |
| Alta de persona sin contacto, con pasaporte alfanumérico y ceros | `200`; duplicado exacto `409`; mismo número con otro tipo `200`. |
| Empresa con número de prueba y DV incorrecto/correcto | `400` / `200`. |
| Edición, baja y reactivación | El contacto se actualizó y el número original se conservó. Baja `204`, aparece en inactivos y sale del selector. Reactivación `200`. |
| Separación de permisos | Usuario de selector recibió `200` en selector y `403` en lista administrativa, alta y exportación. DTO del selector: ID, nombre, tipo y documento; sin contacto. |
| Filtros y exportación | Combinación de tipo, estado, tamaño y orden devolvió `200`. CSV y XLSX filtrados devolvieron `200`; no se verificó su contenido celda por celda. |
| Interacción comprador–venta | Con caja y stock de prueba, venta sin cliente ni tipo explícito `200` como `CONSUMIDOR_FINAL`; venta identificada `200` como `CLIENTE_REGISTRADO`; cliente desactivado `404`. SQL confirmó una venta sin FK y otra con FK, sin aumentar el padrón. Los primeros intentos con producto sin stock devolvieron `400`; pasaron al completar el fixture. |

### Hallazgos y plan de Clientes

1. **P1 — Corregir búsqueda de empresas.** Crear «Empresa Sintetica» y buscar el nombre completo: la API retorna cero filas. La consulta quita espacios a la entrada, pero no a la razón social almacenada. Criterio: coincidencia por nombre completo y parcial en lista, selector y exportación; probar espacios y búsqueda literal.
2. **P1 — Alinear identificación entre API y formulario.** Un PUT con número distinto y tipo distinto devuelve `200`: conserva el número, pero cambia el tipo (se reprodujo dejando un pasaporte alfanumérico como cédula). Propuesta: tratar tipo, número y DV como conjunto, rechazar cambios explícitos con un error claro y permitir editar contacto. Antes de fijar el contrato, confirmar si existirá un flujo administrativo de corrección de identidad y si los documentos alfanuméricos distinguen mayúsculas: la API acepta la variante por capitalización, aunque la búsqueda no las distingue. Criterio: identidad estable, validación coherente por tipo y, si se acuerda normalización, preflight de colisiones y conflicto determinista sin perder ceros.
3. **P2 — Corregir el formulario.** Agrupar tipo, número y DV en Identificación, mostrar NIT antes del DV y asociar los errores de negocio al campo conservando el borrador. Criterio: alta de persona y empresa, DV inválido corregible, edición y vista móvil/teclado verificadas en navegador.
4. **P2 — Consolidar sin mover otros dominios.** Cubrir primero altas, edición, estado, permisos, exportaciones, búsqueda y concurrencia con pruebas de Clientes. Después consolidar transacción, mapeo y auditoría de las rutas legacy del servicio sin cambiar API ni consumidores. Criterio: paridad demostrada y auditoría coherente con la escritura. No mover la entidad compartida ni implementar alta rápida por conveniencia en esta fase.

La suite Node de Clientes aprobó 2 casos. El test de contrato de Venta cubre el DTO, no un cobro persistido; la comprobación HTTP anterior aporta esa evidencia. Quedan pendientes navegador autenticado, verificación de contenido exportado y duplicados concurrentes. No se modificó código de aplicación.

### Correcciones P1 de Clientes

- [ClienteService](../SistemaPOSJCS_backend/src/main/java/com/sistemaposjcs/sistemaposjcs/modules/clientes/service/ClienteService.java): el filtro común normaliza espacios y mayúsculas en la razón social y trata los comodines de SQL como texto. El PUT conserva los campos obligatorios del contrato y valida la identidad antes de mutar la entidad; un cambio de tipo de cliente, tipo/número de documento o DV retorna `400 CLIENTE_IDENTIDAD_INMUTABLE`. El contacto sigue siendo editable. Un DV vacío y uno ausente son equivalentes cuando el registro no tiene DV.
- [Formulario](../SistemaPOSJCS_frontend/src/modules/clientes/components/ClientFormDialog.jsx) y [validación](../SistemaPOSJCS_frontend/src/modules/clientes/validation/clienteSchema.js): preservan en el payload la identificación original y envían los datos editables. El orden visual no cambió.
- **Alfanuméricos:** búsqueda insensible a mayúsculas; persistencia y unicidad exactas por tipo+número, por lo que variantes de capitalización pueden coexistir. No se modificó la regla, ningún índice ni los datos existentes.
- **Propuesta para colisiones, no aplicada:** si se acuerda comparar sin distinguir mayúsculas, inventariar primero grupos por tipo y número normalizado en modo lectura, preservando ceros iniciales. Revisar cada grupo con negocio y sus referencias a ventas/auditoría; no fusionar automáticamente. Una migración futura debe abortar si quedan colisiones y solo entonces incorporar la restricción normalizada y la respuesta determinista de conflicto.
- **Regresión:** [ClienteHttpPostgresTest](../SistemaPOSJCS_backend/src/test/java/com/sistemaposjcs/sistemaposjcs/modules/clientes/ClienteHttpPostgresTest.java) pasó con JWT real y PostgreSQL 17 descartable en `55441`. Comprueba búsqueda completa/parcial en listado y selector, contenido filtrado de CSV/XLSX, búsqueda literal, los cuatro campos bloqueados, rechazo sin modificar el contacto, edición válida y DV vacío para persona. Maven reportó **3 aprobadas** con las dos pruebas existentes del contrato de comprador. El primer arranque del test falló por falta de configuración CORS aislada; al declararla pasó.
- **Frontend:** [clientes.test.js](../SistemaPOSJCS_frontend/tests/clientes.test.js) añade la regresión del payload. `node --test tests/*.test.js`: **19 aprobadas**. `npm.cmd run build`: aprobado con aviso de tamaño del bundle.
- **Pendiente:** reorganización visual NIT → DV, recorrido autenticado del formulario en navegador y decisión sobre normalización. No hubo cambios en Ventas, Caja ni Inventario.

### P2 — Formulario de Clientes

- [Formulario](../SistemaPOSJCS_frontend/src/modules/clientes/components/ClientFormDialog.jsx) y [estilos](../SistemaPOSJCS_frontend/src/modules/clientes/components/ClientFormDialog.module.css): Identificación agrupa tipo de cliente, tipo de documento, número y DV; los nombres/razón social y el contacto quedan en secciones propias. La edición bloquea los cuatro campos de identidad.
- [Validación](../SistemaPOSJCS_frontend/src/modules/clientes/validation/clienteSchema.js): requisitos del número de NIT alineados al backend; errores estructurados, DV y duplicado en su campo; fallos generales en el diálogo. No se cierra ni se reinicializa el formulario si falla el guardado.
- **Playwright, Chromium a 390 px y API real:** Vite en `53003`, Spring Boot en `58091` y PostgreSQL descartable en `55442`, con datos sintéticos. Alta de persona con pasaporte y ceros iniciales `200`; NIT antes del DV en una columna, sin desbordamiento horizontal del diálogo y Tab de NIT a DV; DV incorrecto `400`, mensaje junto al campo y borrador intacto; corrección y alta de empresa `200`; edición `200`, identidad bloqueada y teléfono confirmado tras recarga. El guion necesitó el ejecutable de Chromium instalado y etiquetas Unicode preservadas en PowerShell.
- **Regresión:** [pruebas de Clientes](../SistemaPOSJCS_frontend/tests/clientes.test.js) cubren el mapeo de errores y conservación de identidad. `node --test tests/*.test.js`: **20 aprobadas**. `npm.cmd run build`: aprobado con el aviso existente de tamaño del bundle.
- **Pendiente de otros bloques:** política de unicidad alfanumérica y refactor del servicio. No se cambiaron backend, Ventas, Caja ni Inventario en P2.

### Cierre técnico de Clientes — transacciones y concurrencia

- **Reproducción original:** en un esquema descartable, un trigger de prueba demoró el INSERT para solapar dos POST del mismo tipo y número. El índice existente rechazó el duplicado y se obtuvo `200/409`, una fila y un evento de alta. Después, una restricción temporal que rechazaba nuevas filas de auditoría de Clientes hizo que el alta original devolviera indebidamente `200`, aunque PostgreSQL rechazó el evento. La llamada interna al método anotado no abría una transacción de servicio y el error quedaba atrapado.
- **Corrección limitada a Clientes:** [servicio](../SistemaPOSJCS_backend/src/main/java/com/sistemaposjcs/sistemaposjcs/modules/clientes/service/ClienteService.java) abre la transacción en los puntos de entrada, no silencia fallos de auditoría, unifica activación/baja y conserva el mensaje habitual cuando la carrera alcanza el índice de unicidad. El [repositorio](../SistemaPOSJCS_backend/src/main/java/com/sistemaposjcs/sistemaposjcs/modules/clientes/repository/ClienteRepository.java) bloquea la fila al editar o cambiar estado. La entidad compartida, la restricción existente y el criterio exacto de capitalización no cambian.
- **Regresión:** [ClienteHttpPostgresTest](../SistemaPOSJCS_backend/src/test/java/com/sistemaposjcs/sistemaposjcs/modules/clientes/ClienteHttpPostgresTest.java) usa HTTP real, JWT y PostgreSQL 17 descartable en `55443`. Cubre altas simultáneas, evento único, actor y secuencia de edición/baja/reactivación, y rechazo de auditoría en las cuatro escrituras con comprobaciones de rollback.
- **Resultado:** la regresión corrigió el alta parcial: al fallar auditoría las cuatro operaciones devolvieron `409`; no se creó la fila fallida, el correo anterior se conservó, no cambió el estado y no se agregó ningún evento fallido. La carrera conservó `200/409`, una sola fila y un único evento. La suite completa de Maven pasó **171 pruebas, 0 fallidas, 0 errores, 0 omitidas** con destino de prueba explícito; `node --test tests/*.test.js` pasó **20 pruebas**. Los avisos de PostgreSQL por clave duplicada y por la restricción temporal fueron provocados por la regresión.
- **Pendientes externos al cierre:** decisión sobre normalización de documentos y despliegue. No se migró la entidad compartida, no se tocaron bases existentes y no se editaron Ventas, Caja ni Inventario.

### Tablas compactas y detalles — Clientes, Productos, Usuarios y Módulos

- **Cierre de fase UX/UI (decisión del usuario):** se conserva la dirección visual azul POSJCS, los formularios agrupados y los diálogos de detalle. El diseño final devuelve los criterios de orden a sus cabeceras; no hay menú adicional de orden. Clientes y Productos muestran cada dato en su columna, sin subtítulos duplicados. La tabla CRUD ofrece «Columnas» y «Mostrar todas»: la primera columna y las acciones disponibles permanecen visibles, y la selección no se guarda al salir. Las flechas superiores desplazan la tabla sin bajar a la barra inferior.
- **Evidencia y límites del cierre:** durante la fase pasaron las 20 pruebas frontend y el build (con el aviso conocido de tamaño). La regresión de las cuatro tablas a 390 px con API simulada verificó el orden y las flechas antes de incorporar el selector de columnas. Para el selector se repitieron la suite existente y el build, sin una nueva prueba de navegador de esa interacción. Quedan como verificaciones puntuales, no como rediseño abierto: ambos conflictos de código y el guardado pendiente de Productos, y los recorridos completos de vistas legacy. La consulta de disponibilidad mientras se escribe sigue aplazada.

- **Ajuste posterior:** los criterios de orden volvieron a las cabeceras en los cuatro módulos; se retiró el menú adicional. En pantallas estrechas se permite desplazamiento horizontal dentro de la tabla, sin desbordar la página. Se conservan los modales de detalle y los criterios de orden del servidor.

- **Base visual global A:** el tema raíz aplica paleta, Poppins, superficies, botones, foco, alertas y estructura visual de diálogos también a rutas legacy. Los estilos locales reutilizan los tokens. Ventas, Cajas e Inventario alinean cantidades e importes sin cambiar sus consultas. Reportes distingue un fallo de carga de datos vacíos y permite reintentar.
- **Verificación:** 20 pruebas frontend, build correcto con el aviso de tamaño existente, y regresión Chromium a 390 px de las cuatro tablas con API simulada. No se verificaron operaciones con datos reales, ni se reemplazaron los manejadores de validación propios de módulos legacy. Productos sigue comprobando duplicados mediante la respuesta final del servidor.
- **Cobertura visual:** Chromium navegó las 18 rutas a 1366 y 390 px con cuenta sintética y comprobó la presencia de los tokens del tema. Este recorrido comprueba la base global, no la carga completa de cada vista: algunas todavía estaban resolviendo sesión o datos al tomar la medición. No constituye una certificación responsive de todos los contenidos, estados ni diálogos legacy.

- **Piloto UX de Productos — fase Tablas y móvil cerrada:** el criterio activo se mantiene visible con las opciones adicionales plegadas. Precio y stock se alinean a la derecha y los botones de fila se apilan en móvil. Chromium a 390 px con API simulada confirmó orden por teclado, resumen de orden, alineación y paridad de búsqueda, filtros, paginación y solicitudes de exportación con un perfil de consulta.
- **Cierre con perfil editor sintético:** en Chromium a 390 × 844 px con CONSULTA y ACTUALIZACION simuladas, los tres botones visibles abrieron sus diálogos (Consultar, Editar y Editar stock mínimo) y se cerraron con Escape sin escrituras. Se corrigió un tooltip que interceptaba el clic y el desbordamiento interno de la variante móvil. Medición final visible/total: página 390/390 px y tabla 356/356 px para la fila probada. No se usaron cuentas ni datos reales.

- **Alcance:** [Clientes](../SistemaPOSJCS_frontend/src/modules/clientes/pages/ClientesPage.jsx) y [Usuarios](../SistemaPOSJCS_frontend/src/modules/usuarios/pages/UsuariosPage.jsx) abren un detalle de solo lectura con los datos del listado. [Productos](../SistemaPOSJCS_frontend/src/modules/productos/pages/ProductosPage.jsx) y [Módulos](../SistemaPOSJCS_frontend/src/modules/modulos/pages/ModulosPage.jsx) conservan su consulta individual. No se cambiaron contratos ni permisos. Los criterios de orden que ya existían en columnas retiradas se mantienen en «Más opciones de orden».
- **Comprobaciones:** `node --test tests/*.test.js`: 20 aprobadas, 0 fallidas, 0 omitidas. `npm.cmd run build`: aprobado con aviso de tamaño del bundle. `git diff --check`: sin errores de espacios.
- **Regresión reproducible:** [guion de Playwright](../SistemaPOSJCS_frontend/tests/tablas-compactas.playwright.js), Vite en `127.0.0.1:53004` y Chromium a 390 px con identidad sintética y API simulada. Prueba tabla compacta, apertura por teclado y devolución del foco, detalle sin permiso de edición, búsqueda, filtros, orden, paginación y parámetros de las solicitudes CSV/Excel donde existen. No valida los archivos producidos por el servidor ni una sesión contra la instalación real.
