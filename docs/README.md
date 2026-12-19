# Documentación de SistemaPOSJCS

Este directorio reúne la documentación transversal. Los README de cada aplicación conservan sus instrucciones particulares de ejecución. Drive queda para entregas y evidencias compartidas; la versión editable de estas guías vive aquí.

| Documento | Contenido |
| --- | --- |
| [Matriz](matriz-linea-base.md) y [planificación](informe-director.md) | Evidencia y propuestas; las propuestas no autorizan implementación. |
| [Arquitectura](arquitectura.md) | Componentes, límites y punto de partida Git |
| [MER](datos/mer.md) y [diccionario](datos/diccionario.md) | Modelo inicial y contraste con PostgreSQL |
| [Caja, venta y cierre](flujos/caja-venta-cierre.md) | Recorrido operativo, errores y ajustes |
| [Clientes](modulos/clientes.md) | Ficha piloto de reglas, permisos y validación |
| [Decisiones](decisiones/README.md) | Decisiones vigentes y formato para nuevas decisiones |
| [Proceso PSP](proceso/psp.md) y [plantilla](proceso/plantilla-cambio.md) | Planificación, registro y cierre de cambios |

**Cómo interpretar el estado:** «implementado» significa observado en código local; «verificado» debe indicar la prueba y el entorno; «propuesto» no es un compromiso ni una funcionalidad existente. El trabajo local puede incluir cambios aún no publicados.

**Para retomar desde GitHub:** leer primero el [README raíz](../README.md), las [instrucciones del proyecto](../AGENTS.md) y la ficha o flujo correspondiente. Confirmar las revisiones de ambos hijos, las migraciones aplicadas y el estado de Git antes de editar. Si una ficha y el código discrepan, registrar la diferencia antes de asumir el comportamiento.
