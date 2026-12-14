# Inventario y mapa de traslado de Caja, Ventas y POS

Este inventario corresponde al estado previo al traslado. Los puntos de entrada siguen siendo `/gestion-cajas`, `/mostrar-ventas` y `/nueva-venta`. La política operativa y los contratos del servidor están registrados en [CAJA-CIERRE.md](SistemaPOSJCS_backend/CAJA-CIERRE.md).

## Frontend

Las rutas de archivo de esta tabla son relativas a `SistemaPOSJCS_frontend/src`.

| Origen | Destino modular | Referencias y consumidores comprobados |
| --- | --- | --- |
| `pages/CajaManagement.jsx`, `components/Cajas/`, `hooks/cajas/` | `modules/caja/pages/CajaPage.jsx`, `components/`, `hooks/` del módulo | Router, diálogo de caja, historial, cajas abiertas y apertura delegada. El detalle de caja consulta ventas, movimientos y el detalle de venta. |
| `services/cajaService.js`, `services/movimientosCajaService.js` | `modules/caja/services/` | Administración, POS y `CajeroDashboard`. Se conserva una reexportación para el dashboard, que consume la respuesta Axios de caja activa. |
| `styles/cajas/stylesCaja.js` y `abrirCajaSchema` en `validation/validationSchema.js` | `modules/caja/styles/`, CSS Module de página y `modules/caja/validation/` | La página y el detalle usan estilos de Caja. El hook administrativo usa el esquema de apertura y la búsqueda de usuarios mediante el adaptador existente. |
| `pages/VentaManagement.jsx`, `components/Ventas/`, `hooks/ventas/`, `services/ventaService.js` | `modules/ventas/pages/VentasPage.jsx`, `components/`, `hooks/`, `services/` del módulo | Router, detalle de Caja y checkout POS. Listado y exportaciones duplican la normalización de filtros de venta. |
| `pages/POSVenta.jsx`, `components/POSVentaComponents/`, `hooks/pos/`, `styles/pos/stylesPOS.js` | `modules/pos/pages/PosPage.jsx`, `components/`, `hooks/`, `styles/` del módulo | Router, navegación desde Ventas y dashboard cajero, catálogo paginado, carrito, checkout, movimientos, cierre e impresión. |
| Validaciones de conteo y movimientos en diálogos POS | `modules/pos/validation/` | Los diálogos conservan las reglas y mensajes que aplicaban antes del traslado. |

El selector de productos para venta pertenece al servicio de Productos y lo consume el POS. Las operaciones HTTP de Caja y Venta se importan desde sus dominios. Exportaciones, Autenticación, Permisos, servicios de Clientes y los componentes de UI comunes siguen siendo compartidos por sus consumidores actuales. El catálogo de productos conserva su CSS Module, y los estilos estáticos de página tendrán CSS Modules en Caja, Ventas y POS. Los estilos MUI que dependen del tema o estado se ubican junto a su dominio.

## Backend

Las rutas se expresan desde el paquete raíz `com.sistemaposjcs.sistemaposjcs`.

| Origen | Destino | Referencias y consumidores comprobados |
| --- | --- | --- |
| `model.Caja`, `model.MovimientoCaja`, `model.Enum.EstadoCaja`, `model.Enum.TipoMovimiento` | `modules.caja.model` | Controladores, DTOs y repositorios de Caja; asociación desde Venta; reportes y exportaciones. |
| `repository.CajaRepository`, `repository.MovimientoCajaRepository`, `service.CajaService`, `service.MovimientoCajaService` | `modules.caja.repository`, `modules.caja.service` | Registro y correcciones de ventas, cierres y ajustes, auditoría, reportes y exportaciones. |
| `controller.CajaController`, `controller.MovimientoCajaController`, DTOs de apertura, cierre y movimientos | `modules.caja.controller`, `modules.caja.dto` | POS y gestión de Caja. Los DTOs, repositorios y controladores de fotografías y ajustes ya están en Caja. |
| `model.Venta`, `model.ItemFactura`, `model.Enum.MetodoPago` | `modules.ventas.model` | Relación con Caja y Producto, cálculos de ajuste, DTOs, listados y reportes. |
| `controller.VentaController`, `service.VentaService`, `repository.VentaRepository`, DTOs de registro, detalle y venta por caja | `modules.ventas.controller`, `modules.ventas.service`, `modules.ventas.repository`, `modules.ventas.dto` | Checkout, administración y detalle de Caja, auditoría, Inventario, reportes y exportaciones. La prueba de deserialización de registro pasa con Venta. |

`ReporteService`, `QueryExecutorService`, `ExportService` y `ExportController` son consumidores externos a ambos dominios. `AutorizacionInterceptor` conserva las anotaciones y el modelo de acciones. Las entidades conservan sus nombres JPA y de tabla para las consultas y asociaciones existentes. Los DTOs de solicitud legacy `VentaRequestDTO` e `ItemVentaRequestDTO` quedan como tipos de transición. Lo validado por HTTP sigue expuesto en los mismos controladores, incluidas las consultas legacy de caja activa por usuario y de ventas por caja. Las comprobaciones de paridad usan las pruebas existentes de contrato, persistencia y navegador.
