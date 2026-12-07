DO $$
DECLARE
    current_table record;
    contains_rows boolean;
BEGIN
    FOR current_table IN
        SELECT tablename
        FROM pg_tables
        WHERE schemaname = 'takt'
    LOOP
        EXECUTE format(
            'SELECT EXISTS (SELECT 1 FROM %I.%I LIMIT 1)',
            'takt',
            current_table.tablename
        ) INTO contains_rows;

        IF contains_rows THEN
            RAISE EXCEPTION 'O schema legado takt contem dados na tabela %. Migração interrompida.', current_table.tablename;
        END IF;
    END LOOP;
END
$$;

DROP SCHEMA IF EXISTS takt CASCADE;
