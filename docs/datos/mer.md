# Modelo entidad–relación inicial

**Alcance:** catálogo, autorización y operación Caja–Venta. Vista parcial derivada del código y contrastada el 14 de diciembre de 2026 con las claves, nulabilidad e índices de `sistemaposjcs.public` en PostgreSQL local. La inspección terminó con `ROLLBACK`; no leyó filas de negocio ni modificó la instalación.

```mermaid
erDiagram
    MODULOS ||--o{ ACCIONES_MODULO : define
    ACCIONES_MODULO ||--o{ PERMISOS_USUARIO_ACCION : habilita
    USUARIOS ||--o{ PERMISOS_USUARIO_ACCION : recibe
    TRATAMIENTOS_IVA o|--o{ PRODUCTOS : clasifica
    CATEGORIAS ||--o{ PRODUCTOS : agrupa
    USUARIOS ||--o{ CAJAS : opera
    CAJAS ||--o{ VENTAS : registra
    USUARIOS ||--o{ VENTAS : vende
    CLIENTES o|--o{ VENTAS : identifica
    CAJAS ||--o{ MOVIMIENTOS_CAJA : contiene
    USUARIOS ||--o{ MOVIMIENTOS_CAJA : registra
    CAJAS ||--o| CIERRES_CAJA : conserva
    USUARIOS ||--o{ CIERRES_CAJA : cierra
    CAJAS ||--o{ AJUSTES_CAJA : recibe
    USUARIOS ||--o{ AJUSTES_CAJA : realiza
    VENTAS o|--o{ AJUSTES_CAJA : referencia
```

## Contraste con una instalación

Ejecutar [inspeccionar-esquema.sql](inspeccionar-esquema.sql) con una conexión autorizada a la base de destino. Verificar columnas y nulabilidad, claves, checks e índices; anotar fecha, esquema y revisión del código. El archivo solo consulta metadatos dentro de una transacción de lectura. No versionar resultados sin revisarlos.

## Relaciones complementarias observadas

- `items_factura` referencia ventas y productos; `id_venta` es nullable en el esquema inspeccionado.
- `movimientos_inventario` referencia productos; `auditoria` referencia usuarios.
- `reglas` conserva referencias a usuarios y módulos por compatibilidad.
- `empresa` y `jwt_revocados` no tienen claves foráneas en el esquema inspeccionado.

Estas relaciones pueden tener diagramas separados cuando se documenten sus dominios. Mantener separadas las relaciones **observadas** de las **propuestas**.
