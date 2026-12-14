# Caja → venta → cierre → ajuste

```mermaid
flowchart TD
    A[Consultar caja propia] --> B{¿Hay caja abierta?}
    B -- No --> C[Abrir con fondo inicial]
    B -- Sí --> D[Registrar venta]
    C --> D
    D --> E[Registrar entradas y salidas cuando correspondan]
    E --> F[Contar efectivo y confirmar transferencias]
    F --> G{¿Hay diferencia?}
    G -- Sí --> H[Registrar observación]
    G -- No --> I[Guardar fotografía de cierre]
    H --> I
    I --> J[Consultar reporte]
    I --> K[Ajuste separado con permiso y motivo, si aplica]
```

- La caja y el vendedor se resuelven en el servidor. Caja propia, operación delegada y cierre forzado tienen permisos separados.
- Sin caja, la consulta propia devuelve `404 CAJA_NO_ABIERTA`; un intento de cobrar sin caja se distingue con `409 CAJA_REQUERIDA`. Una operación incompatible con una caja cerrada puede devolver `409 CAJA_CERRADA`. `401` corresponde a autenticación y `403` a autorización.
- **Efectivo esperado:** fondo inicial + ventas activas en efectivo + entradas − salidas. **Transferencia esperada:** ventas activas por transferencia. **Diferencia:** real − esperado, por medio. **Monto final real:** efectivo real + transferencia real.
- El cierre forzado no inventa un conteo. El ajuste no modifica la fotografía original. Los cierres históricos sin fotografía deben distinguirse de los cierres con fotografía.

[Contrato detallado de cierre](../../SistemaPOSJCS_backend/CAJA-CIERRE.md) · [Mapa del refactor](../../REFACTOR-CAJA-VENTAS.md). Los recorridos anteriores son evidencia histórica; no se repitieron en esta fase documental.
