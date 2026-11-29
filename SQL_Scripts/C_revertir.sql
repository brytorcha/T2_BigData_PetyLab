USE PETYLAB;
SET NOCOUNT ON; SET XACT_ABORT ON;
IF OBJECT_ID('exp.baseline') IS NULL THROW 50010, 'No existe exp.baseline: no hay nada que revertir (o restaure el .bak).', 1;
BEGIN TRY
    BEGIN TRAN;
    DECLARE @c INT = (SELECT id_cita_max FROM exp.baseline), @m INT = (SELECT id_movimiento_max FROM exp.baseline);
    DELETE FROM dbo.MOVIMIENTO_INVENTARIO WHERE id_movimiento > @m;
    DELETE FROM dbo.PAGO WHERE id_cita > @c;
    DELETE FROM dbo.DETALLE_PRODUCTO WHERE id_cita > @c;
    DELETE FROM dbo.DETALLE_CITA WHERE id_cita > @c;
    DELETE FROM dbo.CITA WHERE id_cita > @c;
    DELETE FROM dbo.MASCOTA WHERE id_cliente IN (SELECT id_cliente FROM dbo.CLIENTE WHERE dni LIKE 'SIM%');
    DELETE FROM dbo.CLIENTE WHERE dni LIKE 'SIM%';
    COMMIT TRAN;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRAN; THROW;
END CATCH;
-- Verificación: debe coincidir con exp.baseline (clientes, citas)
SELECT (SELECT COUNT(*) FROM dbo.CLIENTE) AS clientes, (SELECT COUNT(*) FROM dbo.CITA) AS citas,
       (SELECT COUNT(*) FROM dbo.MOVIMIENTO_INVENTARIO) AS movimientos, b.clientes AS clientes_base, b.citas AS citas_base
FROM exp.baseline b;
