# Diccionario inicial

| Tablas | Regla que conviene conservar | Fuente |
| --- | --- | --- |
| `acciones_modulo`, `permisos_usuario_accion` | El catálogo pertenece a un módulo; una concesión vincula usuario y acción. No inferir acceso de una acción ausente. | [Autorización](../../SistemaPOSJCS_backend/sql/autorizacion-acciones-v1.sql) |
| `productos`, `tratamientos_iva`, `categorias` | El tratamiento clasifica el producto; la categoría permite agruparlo. La unicidad normalizada de categoría depende de la migración. | [Productos](../../SistemaPOSJCS_backend/sql/productos-dominio.sql) · [Categorías](../../SistemaPOSJCS_backend/sql/categorias-nombre-unico.sql) |
| `clientes`, `ventas` | Documento único por tipo y número. Consumidor final no requiere fila de cliente; cliente registrado sí. | [Clientes y ventas](../../SistemaPOSJCS_backend/sql/clientes-ventas-v1.sql) |
| `cajas`, `movimientos_caja`, `cierres_caja`, `ajustes_caja` | El cierre guarda la fotografía de una caja. Los ajustes posteriores van separados y una venta referenciada debe pertenecer a esa misma caja. | [Cierre y ajustes](../../SistemaPOSJCS_backend/sql/caja-cierre-v1.sql) |

El [MER](mer.md) no sustituye este diccionario ni las migraciones. Una restricción en un archivo SQL no demuestra que esté aplicada.
