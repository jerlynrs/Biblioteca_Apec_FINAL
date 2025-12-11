-- MIGRACION: Actualizar tabla de prestamos para sistema de aprobaciones
-- Fecha: 2025-01-06
-- Descripcion: Agrega campos para estado de prestamo y fecha de devolucion real

-- Paso 1: Agregar la columna fecha_devolucion_real si no existe
DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM information_schema.columns
        WHERE table_name = 'prestamos'
        AND column_name = 'fecha_devolucion_real'
    ) THEN
        ALTER TABLE prestamos ADD COLUMN fecha_devolucion_real DATE;
        RAISE NOTICE 'Columna fecha_devolucion_real agregada exitosamente';
    ELSE
        RAISE NOTICE 'Columna fecha_devolucion_real ya existe';
    END IF;
END $$;

-- Paso 2: Agregar la columna estado_prestamo si no existe
DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM information_schema.columns
        WHERE table_name = 'prestamos'
        AND column_name = 'estado_prestamo'
    ) THEN
        ALTER TABLE prestamos ADD COLUMN estado_prestamo VARCHAR(20) DEFAULT 'Pendiente';
        RAISE NOTICE 'Columna estado_prestamo agregada exitosamente';
    ELSE
        RAISE NOTICE 'Columna estado_prestamo ya existe';
    END IF;
END $$;

-- Paso 3: Agregar el constraint CHECK si no existe
DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM information_schema.constraint_column_usage
        WHERE table_name = 'prestamos'
        AND constraint_name LIKE '%estado_prestamo%'
    ) THEN
        ALTER TABLE prestamos
        ADD CONSTRAINT prestamos_estado_prestamo_check
        CHECK (estado_prestamo IN ('Pendiente', 'Aprobado', 'Devuelto', 'Rechazado'));
        RAISE NOTICE 'Constraint CHECK agregado exitosamente';
    ELSE
        RAISE NOTICE 'Constraint CHECK ya existe';
    END IF;
END $$;

-- Paso 4: Actualizar registros existentes
-- Los prestamos antiguos se marcan como 'Aprobado' por defecto
UPDATE prestamos
SET estado_prestamo = 'Aprobado'
WHERE estado_prestamo IS NULL OR estado_prestamo = 'Pendiente';

RAISE NOTICE 'Registros existentes actualizados a estado Aprobado';

-- Paso 5: Hacer empleado_id nullable para permitir solicitudes sin bibliotecario asignado
ALTER TABLE prestamos ALTER COLUMN empleado_id DROP NOT NULL;

RAISE NOTICE 'Columna empleado_id ahora permite valores NULL';

-- Verificacion final
DO $$
DECLARE
    total_prestamos INTEGER;
    prestamos_pendientes INTEGER;
    prestamos_aprobados INTEGER;
BEGIN
    SELECT COUNT(*) INTO total_prestamos FROM prestamos;
    SELECT COUNT(*) INTO prestamos_pendientes FROM prestamos WHERE estado_prestamo = 'Pendiente';
    SELECT COUNT(*) INTO prestamos_aprobados FROM prestamos WHERE estado_prestamo = 'Aprobado';

    RAISE NOTICE '=== MIGRACION COMPLETADA ===';
    RAISE NOTICE 'Total de prestamos: %', total_prestamos;
    RAISE NOTICE 'Prestamos pendientes: %', prestamos_pendientes;
    RAISE NOTICE 'Prestamos aprobados: %', prestamos_aprobados;
    RAISE NOTICE '============================';
END $$;

COMMIT;
