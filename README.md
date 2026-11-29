# PETYLAB — Solución de Business Intelligence y Big Data

## Descripción del proyecto

**PETYLAB** es un proyecto académico desarrollado para el curso de **Base de Datos Avanzadas y Big Data**. Su objetivo es diseñar e implementar soluciones de análisis de datos para una clínica veterinaria, facilitando el seguimiento de citas, ventas, inventario, promociones y metas comerciales.

El proyecto integra dos enfoques complementarios:

- **Business Intelligence (BI):** implementación de un Data Mart dimensional en SQL Server, procesos ETL con T-SQL y SQL Server Integration Services (SSIS), y visualización de indicadores mediante Power BI.
- **Big Data:** procesamiento de datos mediante Apache Spark y PySpark en Databricks, siguiendo la arquitectura Medallion (Bronze, Silver y Gold), con almacenamiento Delta Lake e integración con MongoDB Atlas.

La solución busca mejorar la disponibilidad de información para la toma de decisiones y evaluar el comportamiento del procesamiento ante diferentes volúmenes de datos, formatos de almacenamiento y estrategias de consulta.

## Objetivos

- Diseñar e implementar un modelo dimensional para el análisis de la información de PETYLAB.
- Construir un Data Mart OLAP con cinco tablas de hechos y nueve dimensiones.
- Desarrollar procesos ETL para limpiar, transformar, cargar y validar los datos.
- Crear dashboards e indicadores clave de rendimiento (KPIs) para el análisis del negocio.
- Procesar y analizar datos con Apache Spark y PySpark.
- Comparar tiempos de ejecución y alternativas de almacenamiento y consulta.
- Evaluar la integración entre Databricks, Delta Lake y MongoDB Atlas.

## Tecnologías utilizadas

| Tecnología | Aplicación en el proyecto |
|---|---|
| Microsoft SQL Server | Base de datos operacional y Data Mart |
| T-SQL | Creación de esquemas, consultas, transformaciones y procesos ETL |
| SQL Server Integration Services (SSIS) | Implementación del paquete ETL |
| Apache Spark / PySpark | Procesamiento y análisis distribuido |
| Databricks | Ejecución de notebooks y experimentos de Big Data |
| Delta Lake | Persistencia de datos procesados |
| MongoDB Atlas | Almacenamiento documental y experimentación con índices |
| Microsoft Power BI Desktop | Visualización de indicadores y reportes |
| Python | Preparación de datos y medición experimental |

## Arquitectura de la solución

### 1. Business Intelligence

La solución BI utiliza una arquitectura basada en un Data Mart dimensional.

Flujo general:

1. **Base operacional PETYLAB:** contiene la información de clientes, mascotas, empleados, citas y catálogos.
2. **Proceso ETL:** limpia y transforma los datos mediante scripts T-SQL o un paquete SSIS.
3. **Data Mart PetyLab_DW:** almacena los datos organizados para el análisis.
4. **Power BI Desktop:** presenta los indicadores, gráficos y filtros para apoyar la toma de decisiones.

El modelo dimensional utiliza una constelación de hechos para facilitar el análisis de diferentes procesos del negocio.

### 2. Big Data

La solución Big Data utiliza Databricks y Apache Spark para procesar los datos de PETYLAB.

Flujo general:

1. **Bronze:** ingesta de los datos originales y almacenamiento inicial en tablas Delta.
2. **Silver:** limpieza, normalización y depuración de los registros.
3. **Gold:** preparación de datos analíticos, ventas agregadas e indicadores.
4. **MongoDB Atlas:** almacenamiento documental y ejecución de consultas experimentales.
5. **Análisis y visualización:** elaboración de resultados y evaluación del comportamiento del procesamiento.

El notebook incluye datos anonimizados y registros sintéticos para experimentar con distintos volúmenes sin depender de una conexión directa a la base operacional.

## Modelo dimensional

El Data Mart `PetyLab_DW` contiene cinco tablas de hechos y nueve dimensiones.

### Tablas de hechos

| Tabla | Información analizada |
|---|---|
| `Fact_Cita` | Citas, atenciones, cancelaciones y montos asociados |
| `Fact_Venta` | Ventas de servicios veterinarios |
| `Fact_Venta_Producto` | Ventas de productos, descuentos y márgenes |
| `Fact_Inventario` | Movimientos de inventario y cantidades netas |
| `Fact_Meta_Venta` | Metas de ventas por sede y periodo |

### Dimensiones

| Dimensión | Propósito |
|---|---|
| `DimTiempo` | Análisis temporal por fecha y hora |
| `DimCliente` | Análisis por cliente |
| `DimMascota` | Análisis por mascota, especie y raza |
| `DimEmpleado` | Análisis por empleado o veterinario |
| `DimUbicacion` | Análisis por sede y ubicación geográfica |
| `DimServicio` | Análisis de servicios veterinarios |
| `DimMetodoPago` | Análisis por método de pago |
| `DimProducto` | Análisis de productos y categorías |
| `DimPromocion` | Análisis de campañas y promociones |

## Indicadores de gestión (KPIs)

El proyecto contempla indicadores para evaluar el desempeño de la clínica veterinaria, entre ellos:

- Total de citas registradas.
- Tasa de atenciones.
- Tasa de cancelación de citas.
- Facturación total.
- Ticket promedio por atención.
- Ventas netas por servicio.
- Descuentos aplicados sobre las ventas.
- Margen bruto de productos.
- Productos que requieren reposición.
- Rendimiento de las promociones.
- Cumplimiento de metas por sede.
- Identificación de clientes frecuentes e inactivos.
- Tiempo de respuesta de las consultas.

Los indicadores se utilizan para analizar el comportamiento de las citas, las ventas, el inventario y el rendimiento comercial.

## Estructura del repositorio

```text
T2_BigData_PetyLab/
│
├── FOLDER/
│   ├── 2026-2_ISC-Informe_Proyecto_Final_BASAV_PETYLAB.docx
│   ├── PETYLAB_completo (1).sql
│   ├── OLAP_completo.sql
│   ├── ETL_completo.sql
│   ├── PETYLAB_BI.pptx
│   │
│   ├── PetyLab_ETL/
│   │   ├── Package.dtsx
│   │   ├── PetyLab_ETL.dtproj
│   │   ├── PetyLab_ETL.slnx
│   │   └── PetyLab_ETL.database
│   │
│   └── EF/
│       ├── 2026-2_ISC-Informe_Proyecto_Final_BASAV_PETYLAB_completo (2).docx
│       ├── 2026-2_ISC-Informe_Proyecto_Final_BASAV_PETYLAB_completo (2).pdf
│       ├── PETYLAB_completo_1000 (2).sql
│       ├── OLAP_completo.sql
│       ├── ETL_completo.sql
│       ├── PETYLAB_Databricks.ipynb
│       └── diseño.pbix
│
├── SQL_Scripts/
│   └── .gitkeep
│
└── README.md
```

### Contenido principal

- **Scripts SQL:** creación y preparación de la base operacional, creación del Data Mart y ejecución del ETL.
- **Paquete SSIS:** implementación del proceso de integración y carga de datos.
- **Notebook de Databricks:** ingesta, exploración, transformación, almacenamiento y experimentación con datos.
- **Archivo Power BI (`diseño.pbix`):** informe visual de la solución BI.
- **Presentación PowerPoint:** exposición de la problemática, indicadores, arquitectura y resultados del proyecto.
- **Informes DOCX y PDF:** documentación técnica y académica de las soluciones implementadas.

## Instalación y ejecución

### Requisitos

Para trabajar con los componentes del proyecto se necesitan las siguientes herramientas, según el módulo que se quiera ejecutar:

- Microsoft SQL Server.
- SQL Server Management Studio (SSMS) o una herramienta compatible para ejecutar scripts T-SQL.
- SQL Server Integration Services y las herramientas de desarrollo de SSIS compatibles con el proyecto.
- Power BI Desktop.
- Una cuenta de Databricks con acceso a un entorno compatible con el notebook.
- Una instancia de MongoDB Atlas para ejecutar las pruebas de integración documental.

### A. Configuración de la solución BI

**Paso 1. Crear la base operacional**

Abre el script `PETYLAB_completo (1).sql` en SQL Server Management Studio y ejecútalo en la instancia correspondiente.

Este archivo crea la base `PETYLAB` y sus tablas operacionales.

**Paso 2. Crear el Data Mart**

Ejecuta `OLAP_completo.sql`.

Este script crea la base `PetyLab_DW`, las nueve dimensiones y las cinco tablas de hechos.

**Paso 3. Ejecutar el proceso ETL**

Ejecuta `ETL_completo.sql` después de comprobar que las bases de datos y las tablas requeridas existen.

El proceso realiza una recarga completa del Data Mart, poblando primero las dimensiones y después las tablas de hechos, y permite validar los datos cargados.

> **Importante:** el ETL elimina los registros existentes en las tablas del Data Mart antes de volver a cargarlos. Ejecuta el proceso únicamente en un entorno preparado para ello y conserva las copias de seguridad necesarias.

**Paso 4. Abrir el dashboard**

Abre `FOLDER/EF/diseño.pbix` con Power BI Desktop y configura la conexión a la instancia de SQL Server y a la base `PetyLab_DW`, si la configuración guardada no coincide con tu entorno.

Actualiza los datos y revisa las visualizaciones disponibles.

### B. Ejecución del paquete SSIS

Abre la solución `PetyLab_ETL.slnx` o el proyecto `PetyLab_ETL.dtproj` desde un entorno compatible con SQL Server Integration Services.

Antes de ejecutar el paquete:

1. Revisa los administradores de conexión.
2. Configura la conexión a las bases de datos del proyecto.
3. Comprueba que el Data Mart se haya creado correctamente.
4. Ejecuta `Package.dtsx` y revisa los resultados de las tareas.

El paquete incluye tareas para la limpieza, carga de dimensiones, preparación de la dimensión temporal y carga de las tablas de hechos.

### C. Ejecución de la solución Big Data

Abre `FOLDER/EF/PETYLAB_Databricks.ipynb` en un entorno compatible con Databricks.

1. Configura los parámetros del notebook, incluyendo el esquema, el volumen y el conjunto de datos.
2. Instala las dependencias indicadas por el notebook.
3. Configura las credenciales y la conexión segura a MongoDB Atlas.
4. Ejecuta las celdas en orden, desde la ingesta hasta las transformaciones y los experimentos.
5. Revisa las tablas generadas, los resultados y las mediciones de tiempo.

El notebook utiliza tablas Delta y organiza el procesamiento en las capas Bronze, Silver y Gold.

> **Seguridad:** no publiques usuarios, contraseñas, URI de conexión ni otros secretos. Utiliza Databricks Secrets o un mecanismo seguro de configuración y verifica que los permisos de MongoDB Atlas permitan la conexión desde el entorno de ejecución.

## Experimentación de Big Data

El notebook incorpora experimentos para estudiar el rendimiento del procesamiento de datos.

| Experimento | Descripción |
|---|---|
| EXP-04 | Comparación del tiempo de ejecución con 500 y 1000 registros en consultas de agregación y operaciones de unión |
| EXP-05 | Comparación de CSV, Parquet y Delta en almacenamiento, lectura y agregación |
| EXP-06 | Evaluación de `repartition`, número de particiones y particionado físico por año |
| EXP-07 | Comparación de estrategias de `join` y de las API DataFrame y Spark SQL |
| EXP-08 | Comparación de consultas en MongoDB con y sin índices para diferentes cantidades de documentos |

Los escenarios están diseñados para repetirse y registrar tiempos de ejecución, variabilidad y otras métricas que permitan comparar alternativas.

Los resultados dependen del entorno de ejecución, la configuración y los datos utilizados. Deben obtenerse mediante la ejecución de los experimentos, no asumirse de antemano.

## Datos y consideraciones

El proyecto parte de información operacional de PETYLAB que incluye 550 clientes, 550 mascotas y 836 citas.

Los datos comerciales utilizados para las ventas, los productos, las promociones, los movimientos de inventario y las metas incluyen información sintética. El notebook de Big Data incorpora datos anonimizados y registros adicionales generados para las pruebas de volumen.

Por ello:

- Los importes comerciales son datos de prueba y no representan necesariamente ingresos reales.
- Los resultados de los experimentos pueden variar entre ejecuciones y entornos.
- Las credenciales y los datos sensibles deben protegerse.
- Los resultados deben interpretarse teniendo en cuenta las características del conjunto de datos.

## Autores

Proyecto académico desarrollado por el equipo de PETYLAB para el curso de Base de Datos Avanzadas y Big Data.

- Justin Saif Aguilar Medina
- Benjamin Franklin Ramos Zevallos
- Romario Yaret Chujutalli Flores
- Jhon Arestides Huayllas Campos
- Bryan Fabrizzio Torres Chavez

## Estado del proyecto

Proyecto académico con componentes de Business Intelligence y Big Data, documentación técnica, scripts de bases de datos, procesos ETL, notebook experimental y recursos de visualización.

---

**PETYLAB — Integración, procesamiento y análisis de datos para la toma de decisiones.**
