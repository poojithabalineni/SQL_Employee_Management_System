"""Shared psycopg connection helpers."""

from contextlib import contextmanager
from typing import Iterator

import psycopg
from psycopg import Connection


def connection_string() -> str:
    """Return a local PostgreSQL connection string."""
    return "dbname=sql_learning_db"


@contextmanager
def get_connection() -> Iterator[Connection]:
    """Open a connection and always close it after use."""
    connection = psycopg.connect(connection_string())
    try:
        yield connection
    except Exception:
        connection.rollback()
        raise
    else:
        connection.commit()
    finally:
        connection.close()
