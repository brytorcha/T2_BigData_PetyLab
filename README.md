# EF_BigData_PetyLab

Proyecto final de Base de Datos Avanzadas y Big Data (NRC 26058, 2026-2): solución de Inteligencia de Negocios y solución Big Data para la veterinaria PETYLAB.

**Versión final:** etiqueta `v1.0`, rama `main`.
**Licencia:** uso académico.

## Requisitos

- Solución BI: SQL Server con SQL Server Management Studio y Power BI Desktop.
- Solución Big Data: cuenta de Databricks Free Edition y cuenta de MongoDB Atlas.

## Estructura

- `SQL_Scripts/`: scripts de la solución BI.
  - `PETYLAB_completo_1000.sql`: base fuente (550 clientes) y sección final que corrige el stock y amplía a 1,000.
  - `C_revertir.sql`: deshace la ampliación.
  - `D_medir_antes_despues.sql`: mide las consultas con 550 y con 1,000.
  - `OLAP_completo.sql`: Data Mart PetyLab_DW.
  - `ETL_completo.sql`: ETL en T-SQL, validaciones y KPI.
  - `Tarea_Programada_ETL.bat`: tarea programada de Windows.
- `databricks/`: notebook `PETYLAB_Databricks_TODO_EN_UNO_SIN_ARCHIVOS.ipynb`.
- `PowerBI_Dashboards/`: tablero `PetyLab_Dashboard_BI.pbix`.
- `Evidencias/`: una carpeta por evidencia, de `E-01` a `E-11`.

## Orden de ejecución

### Solución BI
1. Ejecutar `PETYLAB_completo_1000.sql` hasta antes de la "SECCIÓN FINAL" y comprobar 550 clientes y 836 citas.
2. Ejecutar `OLAP_completo.sql` y `ETL_completo.sql`, y verificar que las conciliaciones coincidan.
3. Con 550 clientes, medir EXP-01 y EXP-02 (5 repeticiones), el tablero de Power BI (EXP-03) y el tiempo del ETL.
4. Ejecutar la sección final del script (corrige el stock y amplía a 1,000 clientes), volver a ejecutar el ETL y repetir las mediciones.

### Solución Big Data
5. En Databricks, importar el notebook y ejecutarlo con `etiqueta_datos = 550` y luego con `1000`. Los tiempos del pipeline quedan en `pipeline_tiempos` y los experimentos EXP-04 a EXP-07 en `exp_resultados`.
6. En el mismo notebook, cargar las citas a MongoDB y ejecutar EXP-08. La clave de MongoDB se pide al ejecutar la celda y no se guarda en el repositorio.
7. Consolidar los resultados con la Parte 9 del notebook.

## Integrantes

Aguilar Medina, Justin Saif · Ramos Zevallos, Benjamin Franklin · Chujutalli Flores, Romario Yaret · Huayllas Campos, Jhon Arestides · Torres Chavez, Bryan Fabrizzio.

Docente: Victor Isaac Chavez Bardales.
