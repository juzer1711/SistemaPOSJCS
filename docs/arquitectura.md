# Arquitectura

El frontend React/Vite consume la API HTTP de Spring Boot. El backend aplica las reglas de negocio y persiste en PostgreSQL. El frontend usa el cliente HTTP central y JWT Bearer con sesión por pestaña; la autorización efectiva se resuelve en el servidor mediante permisos por usuario, módulo y acción. Ocultar controles en la interfaz no sustituye el permiso del servidor.

| Área | Responsabilidad |
| --- | --- |
| Empresa | Configuración de la instalación y perfil |
| Autenticación y autorización | Sesión, usuarios, módulos, catálogo de acciones y permisos |
| Productos y categorías | Catálogo, identificadores y clasificación tributaria |
| Clientes | Identificación y contacto; selector acotado para POS |
| Caja, ventas y POS | Apertura, cobro, movimientos, cierre y ajustes |
| Inventario, reportes y auditoría | Existencias, consultas y registro de operaciones; revisar consumidores antes de retirar código legado |

Cada dominio mantiene sus reglas y contratos. Se reutilizan componentes y hooks de CRUD donde comparten comportamiento real; el POS compone servicios de varios dominios.

## Punto de partida de esta documentación

Los HEAD locales observados fueron `474a4c4` en backend y `43c79f3` en frontend. La ficha de Clientes incluye cambios locales posteriores a esos HEAD. El padre no tenía un commit inicial al levantar esta base. No se consultaron remotos ni se asumieron reglas de protección de `main`. Ver [separación de repositorios](../MIGRACION.md).

Al publicar, los commits de los hijos deben estar disponibles en sus remotos antes de publicar un commit padre que los referencie. Verificar los gitlinks y que un clon con submódulos pueda resolverlos; no asumir que un push del padre publica el contenido de los hijos.
