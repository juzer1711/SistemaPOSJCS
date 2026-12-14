BEGIN READ ONLY;

SELECT current_database() AS base, current_schema() AS esquema;

SELECT table_name, column_name, data_type, is_nullable
FROM information_schema.columns
WHERE table_schema = 'public'
ORDER BY table_name, ordinal_position;

SELECT r.relname AS tabla, c.conname AS restriccion,
       pg_get_constraintdef(c.oid) AS definicion, c.convalidated AS validada
FROM pg_constraint c
JOIN pg_class r ON r.oid = c.conrelid
JOIN pg_namespace n ON n.oid = r.relnamespace
WHERE n.nspname = 'public'
ORDER BY r.relname, c.conname;

SELECT t.relname AS tabla, i.relname AS indice, x.indisvalid AS valido,
       pg_get_indexdef(i.oid) AS definicion
FROM pg_index x
JOIN pg_class t ON t.oid = x.indrelid
JOIN pg_class i ON i.oid = x.indexrelid
JOIN pg_namespace n ON n.oid = t.relnamespace
WHERE n.nspname = 'public'
ORDER BY t.relname, i.relname;

ROLLBACK;
