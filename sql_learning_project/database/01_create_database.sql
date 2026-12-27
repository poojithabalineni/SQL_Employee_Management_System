SELECT 'CREATE DATABASE sql_learning_db'
WHERE NOT EXISTS (
    SELECT FROM pg_database WHERE datname = 'sql_learning_db'
\gexec
