DO $$
BEGIN
    IF EXISTS ( SELECT FROM pg_tables WHERE tablename = 'disk_lun_map' ) THEN
        IF NOT EXISTS ( 
            SELECT 1 FROM pg_constraint 
            WHERE conname = 'disk_lun_map_lun_id_unique' 
        ) THEN
            ALTER TABLE ONLY disk_lun_map 
            ADD CONSTRAINT disk_lun_map_lun_id_unique UNIQUE (lun_id);
        END IF;
    END IF;
END;
$$;
