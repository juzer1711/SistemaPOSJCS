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

- **Histórica:** compilación backend, prueba del contrato de consumidor final, migración local y build/pruebas frontend. No equivale a validación integral autenticada.
- **Pendiente:** recorrer alta y edición en navegador, documento duplicado, NIT inválido, activación/desactivación, selector con y sin permiso, ventas identificadas y a consumidor final, y ticket. Registrar entorno y resultado.
- **Propuesto:** agrupar NIT y DV en Identificación, en ese orden; dejar correo, teléfono y dirección en Contacto. Revisar que el error de DV se muestre junto al campo.
