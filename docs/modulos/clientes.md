# Clientes

**Objetivo:** mantener clientes identificados y permitir asociarlos al comprobante interno. No implementa emisión de factura electrónica.

## Reglas y permisos

| Operación | Regla |
| --- | --- |
| Administración | `CLIENTES.CONSULTA` para acceder, `INSERCION` para alta, `ACTUALIZACION` para edición y cambio de estado, `REPORTE` para exportar. |
| Identificación | Unicidad por tipo y número; el número se conserva al editar. Empresa usa NIT con dígito verificador separado; la validación aritmética no acredita existencia ante la DIAN. |
| Selector POS | `GET /api/clientes/selector` requiere `CLIENTES.CONSULTA_SELECTOR`. Devuelve clientes activos e identificación mínima, no los datos de contacto. |
| Venta | Consumidor final por defecto; si se elige cliente registrado, el servidor requiere un cliente activo. |
| Alta rápida POS | `CLIENTES.INSERCION_POS` está en el catálogo de la migración; no confundir con un endpoint implementado. |

Fuentes: [backend de Clientes](../../SistemaPOSJCS_backend/src/main/java/com/sistemaposjcs/sistemaposjcs/modules/clientes/) y [frontend de Clientes](../../SistemaPOSJCS_frontend/src/modules/clientes/). El contrato de venta pertenece al dominio Ventas.

## Verificación

La [matriz de línea base](../matriz-linea-base.md) recoge las pruebas HTTP/PostgreSQL de altas, búsqueda, exportaciones, estado, comprador y rollback, además del formulario autenticado en navegador. En empresa, Identificación muestra NIT antes del DV; los cuatro campos de identificación están bloqueados al editar. La tabla muestra cliente, documento, estado y acciones. «Ver detalle» presenta identificación, nombre o razón social y contacto en modo de solo lectura con CLIENTES.CONSULTA. La política de capitalización y la validación de la instalación de destino siguen pendientes.
