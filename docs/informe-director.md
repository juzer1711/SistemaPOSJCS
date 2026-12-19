# POSJCS: preparación del próximo ciclo

**Decisión recomendada:** primero ordenar el repositorio y cerrar la evidencia de Clientes; después probar una tabla compacta en Clientes; por último priorizar brechas de operación con comercios piloto. La arquitectura modular y las pruebas son una base para un POS interno, no una certificación de preparación para cualquier comercio.

## 1. Depuración con inventario, no por antigüedad

| Elemento observado | Disposición propuesta | Comprobación antes de actuar |
| --- | --- | --- |
| [README raíz](../README.md) y [arquitectura](arquitectura.md) | Actualizar el estado vigente y separar hitos históricos. El padre sí tiene commits y gitlinks; Clientes sí tiene frontend. | Contrastar HEAD de los tres repos, punteros y matriz. No presentar referencias locales como estado remoto verificado hoy. |
| [contrato de cierre](../SistemaPOSJCS_backend/CAJA-CIERRE.md), [matriz](matriz-linea-base.md) | Conservar contrato y evidencia. En la matriz, separar pendientes vigentes de pendientes históricos ya resueltos. | Revisar enlaces y consumidores; no borrar pruebas ni convertir resultados históricos en ejecuciones nuevas. |
| [Migraciones SQL](../SistemaPOSJCS_backend/sql/) | Conservar scripts de esquema, datos de referencia y reparación hasta verificar la ruta de instalación y actualización. No confundir consultas de QA con migraciones ejecutables. | Buscar referencias en código, docs y suites. Probar instalación nueva y actualización representativa en una base descartable; no mover los archivos que las pruebas cargan por ruta sin adaptar y verificar sus consumidores. |
| `.cache/`, `.playwright-mcp/`, compilados y dependencias | Tres dumps locales fueron identificados por nombre y tamaño, sin abrirlos. No publicar respaldos, capturas ni exportaciones. Ignorar los artefactos de Playwright que hoy aparecen sin seguimiento; limpiar compilados solo cuando haga falta. | Acordar retención de dumps, copia protegida y restauración comprobada antes de retirar un respaldo. Revisar listado de archivos que entrarían en cada repositorio; conservar metadatos de submódulos. |

Entregable de este bloque: inventario con conservar/actualizar/archivar/retirar y motivo por elemento. La depuración se acepta cuando no queden enlaces rotos, los procedimientos vigentes son inequívocos y las pruebas siguen encontrando sus scripts. Esta sección conserva el criterio de planificación; no es el registro de la ejecución de limpieza.

## 2. Listados orientados a la tarea

Piloto en **Clientes**. Reutilizar `CrudDetailDialog`, que [Productos](../SistemaPOSJCS_frontend/src/modules/productos/pages/ProductosPage.jsx) ya usa. No crear un segundo sistema de tablas ni meter todos los campos en el modal de edición.

| Módulo | Resumen en tabla | Detalle de solo lectura |
| --- | --- | --- |
| [Clientes](../SistemaPOSJCS_frontend/src/modules/clientes/pages/ClientesPage.jsx) | Nombre o razón social, documento con tipo, estado y acciones | Identificación, DV cuando aplica, contacto y dirección. |
| [Productos](../SistemaPOSJCS_frontend/src/modules/productos/pages/ProductosPage.jsx) | Nombre, código principal, precio, stock y estado; categoría si aporta a la consulta | Ambos códigos, impuestos, stock mínimo, unidad y costo solo para quien deba conocerlo. El modal ya existe. |
| [Usuarios](../SistemaPOSJCS_frontend/src/modules/usuarios/pages/UsuariosPage.jsx) | Usuario, nombre, estado y acciones | Documento y contacto; nunca claves o hashes. |

Categorías es corta y ya tiene detalle; Módulos ya ofrece información; Empresa es un perfil único y Reglas una matriz. No forzarles el patrón. Caja y Ventas ya tienen detalle operativo y quedan para sus fases.

**Aceptación del piloto:** «Ver detalle» funciona con permiso de consulta sin requerir edición; teclado, cierre y devolución de foco; comprobación a 390 px y escritorio; conservar búsqueda, filtros, paginación y exportación. Ocultar columnas no limita acceso: si el dato no debe llegar al cliente, revisar el DTO y la autorización backend como cambio de contrato explícito. No añadir un endpoint si la respuesta actual ya aporta los campos autorizados.

## 3. Qué reforzar en lo refactorizado

- **Autenticación, autorización, Usuarios y Reglas:** la evidencia cubre token real, denegaciones y cambios de permisos, incluso recuperación ante fallo de red. Convertir recorridos manuales críticos en pruebas repetibles y definir perfiles de permisos recomendados para instalaciones, sin introducir roles por debajo de la matriz.
- **Clientes:** cierre técnico acreditado en PostgreSQL descartable; antes de desplegar, comprobar índice único y datos históricos con consultas de solo lectura. Mantener la decisión pendiente sobre mayúsculas separada del piloto visual.
- **Empresa, Productos y Categorías:** el perfil es de una empresa por instalación; verificar configuración, respaldo, logo y actualización en entorno representativo. Mantener clasificación tributaria del catálogo separada del cálculo y la evidencia fiscal de una venta. No confundir un tratamiento de IVA en producto con cumplimiento de facturación.
- **Caja, Ventas, POS e Inventario:** existe evidencia del recorrido de caja, comprador y cierre. Ello no cubre todas las correcciones comerciales ni acredita refactor funcional completo. Mantenerlos fuera del piloto; cada brecha requiere alcance y criterios propios.

## 4. Tamaño de negocio y casos POS

- **Pequeño, una sede:** candidato a piloto de comprobante interno. Antes de operar, validar un día representativo con dos usuarios, apertura, venta, anulación o devolución según política, cierre, restauración y recuperación de una falla. Tener una regla acordada para errores de cobro y ventas duplicadas.
- **Mediano:** no acreditado. Primero medir volumen y concurrencia reales, operación con varias cajas, trazabilidad de stock, cierres por turno, exportaciones, restauración y monitoreo. Acordar métricas de tiempos de respuesta y recuperación con el comercio; no prometer capacidad por haber modularizado el código.
- **Grande o multisede:** no acreditado. Requiere decisiones explícitas sobre sucursales, stock por sede, segregación de acceso, operación sin conexión si aplica, integraciones, disponibilidad y soporte. Diferenciar instalar una instancia por cliente de operar varias sedes o empresas en una instancia.

**Casos para priorizar, no promesas ni requisitos universales:** reintentos de cobro con resultado desconocido e idempotencia; pagos mixtos y conciliación; devoluciones parciales y su efecto en stock, caja e impuestos; entradas, ajustes y conteos de inventario; congelación de precios e impuestos históricos; fallas de impresora o red; respaldo restaurable. Facturación electrónica, promociones, crédito, compras y operación offline se evalúan contra el segmento objetivo, no por completar una lista. La revisión no certifica cumplimiento fiscal.

## 5. Instrucciones al agente director

1. **Ticket A — Higiene y documentación.** Confirmar inventario y propuestas de retiro antes de borrar; conciliar el README, el índice y la matriz. Mantener instrucciones y decisiones en Git; no publicar material de QA o backups.
2. **Ticket B — Piloto de tabla y detalle de Clientes.** Definir columnas con el usuario, ejecutar la aceptación anterior y medir si facilita encontrar e inspeccionar clientes. Solo después decidir si aplicar el patrón a Usuarios y simplificar Productos.
3. **Ticket C — Operación objetivo.** Elegir un negocio piloto y sus casos imprescindibles. Para cada brecha registrar estado: acreditado, implementado sin verificar, pendiente o fuera de alcance. No generar un refactor transversal de Ventas, Caja o Inventario a partir de este informe.

Usar el [PSP ligero](proceso/psp.md) y su [plantilla](proceso/plantilla-cambio.md): estimación y aceptación antes, tiempo real por fase y defectos durante, evidencia y una mejora concreta al cierre. No inventar métricas retrospectivas. La [matriz](matriz-linea-base.md) registra 171 pruebas backend, 20 frontend y verificaciones específicas en navegador y PostgreSQL descartable; son evidencia focalizada, no pruebas de carga, fiscalidad ni operación continua. Este informe se basa en inspección local y no repitió las suites.
