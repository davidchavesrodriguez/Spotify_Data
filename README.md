# Spotify Data Transformation Pipeline (ELT)

## Descripción del Proyecto
Este proyecto implementa un pipeline de datos profesional. El objetivo principal es transformar un dataset "sucio" de canciones de Spotify (Top 2023 de Kaggle) en una estructura de datos optimizada para analítica de negocio, aplicando principios de **Data Quality** y **Analytics Engineering**.

El proyecto simula un entorno real de trabajo donde los datos pasan de una capa de aterrizaje (Raw) a una capa de negocio lista para ser consumida por herramientas de visualización de datos.

## Stack Tecnológico
* **Almacenamiento:** Snowflake (Cloud Data Warehouse).
* **Transformación:** dbt Cloud (Analytics Engineering).
* **Control de Versiones:** GitHub.
* **Dataset Origen:** Spotify Top Songs 2023 (CSV).

## Arquitectura de Datos
El pipeline sigue un flujo ELT estructurado en tres niveles dentro de Snowflake para garantizar la trazabilidad y la limpieza:

1. **Capa Bronze (Raw):** Almacena los datos brutos cargados directamente desde el archivo CSV.
2. **Capa Silver (Staging):** Se encarga de la limpieza técnica. Aquí se normalizan los nombres de las columnas al castellano, se unifican los formatos de fecha y se transforman tipos de datos (como el número de reproducciones) asegurando que no haya errores de carga.
3. **Capa Gold (Marts):** Es la capa de valor. Se generan tablas de hechos como el rendimiento de los artistas, utilizando funciones de ventana para crear rankings de popularidad y promedios de métricas musicales.

## Calidad del Dato y Tests
Para asegurar que la información sea siempre fiable, se han configurado validaciones automáticas mediante dbt:
* **Integridad:** Se comprueba que no existan canciones duplicadas ni nombres vacíos.
* **Consistencia:** Se valida que columnas críticas como la tonalidad de la canción solo contengan valores permitidos.
* **Alertas:** El sistema está configurado para avisar si detecta anomalías en el volumen de reproducciones sin detener el proceso innecesariamente.

## Cómo ejecutarlo
Para poner en marcha el pipeline, se recomienda seguir estos pasos:
* **Configuración:** Clonar el repositorio y vincularlo a tu proyecto de dbt Cloud conectado a Snowflake.
* **Dependencias:** Ejecutar la instalación de los paquetes necesarios mediante el comando de dependencias de dbt.
* **Ejecución:** Procesar los modelos de datos con el comando de ejecución habitual para crear las tablas y vistas.
* **Validación:** Lanzar los tests de calidad para confirmar que todos los datos cumplen las reglas de negocio establecidas.

## Insights Generados
Gracias a este pipeline, podemos obtener respuestas rápidas a preguntas como:
* ¿Cuál es el Top 10 de artistas con más impacto en 2023?
* ¿Qué relación existe entre la bailabilidad de una canción y su éxito en reproducciones?
* ¿Qué artistas mantienen una mayor frecuencia de lanzamientos exitosos?

## Autor
**David Chaves Rodríguez** - Estudiante de DAW/DAM en transición hacia el mundo del Big Data.