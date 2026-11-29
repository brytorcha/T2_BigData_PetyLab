USE PetyLab_DW;
GO
IF SCHEMA_ID('exp') IS NULL EXEC('CREATE SCHEMA exp');
IF OBJECT_ID('exp.medicion_volumen') IS NULL
CREATE TABLE exp.medicion_volumen (momento VARCHAR(10), integrante VARCHAR(40), consulta VARCHAR(60), citas BIGINT, lineas_servicio BIGINT, rep INT, ms INT, ts DATETIME2 DEFAULT SYSDATETIME());
GO
DECLARE @momento VARCHAR(10) = 'DESPUES';            -- <- cambiar a 'DESPUES' en la segunda corrida
DECLARE @integrante VARCHAR(40) = 'Aguilar';
-- Protección: el Data Mart debe estar al día con PETYLAB (si no, se midió con datos viejos)
IF (SELECT COUNT_BIG(*) FROM PETYLAB.dbo.CITA) <> (SELECT COUNT_BIG(*) FROM dbo.Fact_Cita)
    THROW 50020, 'PetyLab_DW no está al día con PETYLAB: ejecute ETL_completo.sql y vuelva a correr este script.', 1;
-- Cada corrida reemplaza las mediciones anteriores del mismo momento (evita mezclar corridas)
DELETE FROM exp.medicion_volumen WHERE momento = @momento;
DECLARE @citas BIGINT = (SELECT COUNT_BIG(*) FROM dbo.Fact_Cita), @lin BIGINT = (SELECT COUNT_BIG(*) FROM dbo.Fact_Venta);
DECLARE @i INT = 1, @t0 DATETIME2;
WHILE @i <= 5
BEGIN
  -- Q1 transaccional (base fuente)
  SET @t0 = SYSDATETIME();
  SELECT du.distrito, SUM(d.cantidad*d.precio_unitario-d.descuento) f INTO #a
  FROM PETYLAB.dbo.DETALLE_CITA d JOIN PETYLAB.dbo.CITA c ON c.id_cita=d.id_cita JOIN PETYLAB.dbo.MASCOTA m ON m.id_mascota=c.id_mascota
  JOIN PETYLAB.dbo.UBICACION du ON du.id_ubicacion=m.id_ubicacion GROUP BY du.distrito; DROP TABLE #a;
  INSERT exp.medicion_volumen VALUES(@momento,@integrante,'Q1 transaccional (JOIN 4 tablas)',@citas,@lin,@i,DATEDIFF(MILLISECOND,@t0,SYSDATETIME()),DEFAULT);
  -- Q2 Data Mart
  SET @t0 = SYSDATETIME();
  SELECT u.Distrito, SUM(f.Monto_Neto) f INTO #b FROM dbo.Fact_Venta f JOIN dbo.DimUbicacion u ON u.Id_Ubicacion=f.Id_Ubicacion GROUP BY u.Distrito; DROP TABLE #b;
  INSERT exp.medicion_volumen VALUES(@momento,@integrante,'Q2 Data Mart (estrella)',@citas,@lin,@i,DATEDIFF(MILLISECOND,@t0,SYSDATETIME()),DEFAULT);
  -- Q3 mensual por servicio (la del dashboard)
  SET @t0 = SYSDATETIME();
  SELECT t.año, t.mes, s.Nombre, SUM(f.Monto_Neto) m INTO #c FROM dbo.Fact_Venta f JOIN dbo.DimTiempo t ON t.id_Tiempo=f.Id_Tiempo JOIN dbo.DimServicio s ON s.Id_Servicio=f.Id_Servicio GROUP BY t.año,t.mes,s.Nombre; DROP TABLE #c;
  INSERT exp.medicion_volumen VALUES(@momento,@integrante,'Q3 mensual por servicio (Data Mart)',@citas,@lin,@i,DATEDIFF(MILLISECOND,@t0,SYSDATETIME()),DEFAULT);
  SET @i += 1;
END;
GO
-- Resumen para comparar y capturar
SELECT consulta, momento, MAX(citas) AS citas, COUNT(*) n, MIN(ms) min_ms, MAX(ms) max_ms, AVG(ms) prom_ms, CAST(STDEV(ms) AS DECIMAL(10,1)) desv_ms
FROM exp.medicion_volumen GROUP BY consulta, momento ORDER BY consulta, momento DESC;
-- Control de calidad del DW (esperado 0): stock negativo
SELECT COUNT(*) AS productos_stock_negativo FROM (SELECT Id_Producto, SUM(Cantidad_Neta) s FROM dbo.Fact_Inventario GROUP BY Id_Producto) x WHERE s < 0;
GO
