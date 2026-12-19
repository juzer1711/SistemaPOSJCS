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

## Repositorios y evidencia

El [README raíz](../README.md) describe los submódulos. La [matriz](matriz-linea-base.md) documenta las revisiones observadas y los resultados, incluidos cambios locales posteriores a la línea base publicada.

Al publicar, los commits de los hijos deben estar disponibles en sus remotos antes de publicar un commit padre que los referencie. Verificar los gitlinks y que un clon con submódulos pueda resolverlos; no asumir que un push del padre publica el contenido de los hijos.
