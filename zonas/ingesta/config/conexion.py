"""Conexión de DuckDB a la base Postgres del proyecto (solo lectura).

Uso desde un notebook:

    from conexion import conectar
    con = conectar()
    con.sql("SHOW ALL TABLES").show()
"""

from pathlib import Path

import duckdb


def raiz_proyecto() -> Path:
    """Sube carpetas desde este archivo hasta encontrar docker/docker-compose.yml."""
    for carpeta in Path(__file__).resolve().parents:
        if (carpeta / "docker" / "docker-compose.yml").is_file():
            return carpeta
    raise FileNotFoundError("No se encontró la raíz del proyecto (carpeta con docker/docker-compose.yml)")


def leer_env() -> dict[str, str]:
    """Lee docker/.env como un diccionario clave -> valor."""
    env = {}
    ruta_env = raiz_proyecto() / "docker" / ".env"
    for linea in ruta_env.read_text(encoding="utf-8").splitlines():
        if linea.strip() and not linea.startswith("#"):
            clave, valor = linea.split("=", 1)
            env[clave] = valor
    return env


def _sql_texto(valor: str) -> str:
    """Escribe un valor como literal de texto SQL, duplicando las comillas simples."""
    return "'" + valor.replace("'", "''") + "'"


def conectar() -> duckdb.DuckDBPyConnection:
    """Devuelve una conexión de DuckDB con Postgres adjunto como `pg`, en solo lectura."""
    env = leer_env()
    con = duckdb.connect()
    con.execute("INSTALL postgres;")
    con.execute("LOAD postgres;")

    # El secret vive solo en memoria: desaparece al cerrar la conexión.
    con.execute(f"""
        CREATE OR REPLACE SECRET pg_olist (
            TYPE postgres,
            HOST 'localhost',
            PORT 5432,
            DATABASE {_sql_texto(env["POSTGRES_DB"])},
            USER {_sql_texto(env["POSTGRES_USER"])},
            PASSWORD {_sql_texto(env["POSTGRES_PASSWORD"])}
        );
    """)
    con.execute("ATTACH '' AS pg (TYPE postgres, SECRET pg_olist, READ_ONLY);")
    return con
