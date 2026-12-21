# Olist

Proyecto de aprendizaje de bases de datos con PostgreSQL y el dataset de comercio electrónico de Olist. El alcance aún no está definido y irá cambiando.

## Servicios con Docker

| Servicio | Imagen | Contenedor | Puerto |
|---|---|---|---|
| PostgreSQL | `postgres:19` | `postgres_olist` | 5432 |
| pgAdmin | `dpage/pgadmin4:9.19` | `pgadmin_olist` | 5050 |

### Requisitos

- Docker con Docker Compose.
- Archivo `docker/.env` creado a partir de `docker/.env.example`.

### Comandos

Se ejecutan desde la raíz del repositorio.

| Acción | Comando |
|---|---|
| Levantar los servicios | `docker compose -f docker/docker-compose.yml up -d` |
| Eliminar los contenedores | `docker compose -f docker/docker-compose.yml down` |
| Eliminar contenedores y volúmenes | `docker compose -f docker/docker-compose.yml down -v` |

> **Atención:** `down -v` borra los volúmenes y, con ellos, los datos de PostgreSQL y la configuración de pgAdmin.

### Acceso

- **pgAdmin:** http://localhost:5050, con el correo y la contraseña de `docker/.env`. El servidor PostgreSQL ya aparece registrado; la contraseña se escribe al conectar.
- **PostgreSQL:** `localhost:5432`, con el usuario y la base de datos de `docker/.env`.
