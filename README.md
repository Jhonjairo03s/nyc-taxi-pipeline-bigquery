# 🚖 NYC Taxi Data Pipeline: Optimización y Arquitectura Medallion

Este proyecto implementa un pipeline de datos robusto en **Google BigQuery** para la Autoridad de Transporte de Nueva York. El objetivo principal es transformar un dataset masivo y "sucio" en una tabla maestra optimizada, reduciendo drásticamente los costos operativos y mejorando la velocidad de consulta.

## 📊 Impacto del Proyecto
Gracias a la implementación de **Particionamiento por fecha** y **Clustering por método de pago**, se logró una optimización de recursos notable:

| Métrica | Capa Bronze (Raw) | Capa Gold (Optimized) | Mejora |
| :--- | :--- | :--- | :--- |
| **Bytes Escaneados** | 91.91 MB | 4.46 MB | **-95.1%** |
| **Eficiencia de Costos** | Alta | Muy Baja | 🚀 |

---

## 🏗️ Arquitectura del Pipeline

El flujo sigue la **Arquitectura Medallion** para garantizar la trazabilidad y calidad de los datos:

1.  **Capa Bronze (Raw):** Réplica de los datos originales de enero 2018 (`tlc_yellow_trips_2018`).
2.  **Capa Silver (Cleansed):** * Manejo de nulos en `payment_type`.
    * Eliminación de registros con `total_amount <= 0`.
    * Cálculo de duración de viajes en minutos.
    * Estandarización de nombres de métodos de pago mediante lógica `CASE WHEN`.
3.  **Capa Gold (Curated):** Tabla final `gold_trips_optimized`, diseñada específicamente para consumo de dashboards (Looker/Tableau).

## 🛠️ Stack Tecnológico
* **Engine:** Google BigQuery
* **Lenguaje:** SQL (Standard SQL)
* **Técnicas:** Particionamiento, Clustering, ETL, Data Cleaning.

---

## 📂 Contenido del Repositorio
* `01_setup_bronze.sql`: Creación de infraestructura inicial e ingesta.
* `02_gold_transformation.sql`: Lógica de transformación y carga optimizada.
* `03_audit_performance.sql`: Scripts de validación para comparar rendimiento entre capas.

## 💡 Insights Técnicos
Al trabajar con BigQuery, el particionamiento por `trip_date` permite que las consultas ignoren datos de otros días, mientras que el clustering por `payment_method` organiza los datos internamente para acelerar los filtros frecuentes. Esto no solo hace las consultas más rápidas, sino que minimiza el consumo de la cuota de procesamiento.

---
*Proyecto realizado como parte de mi portafolio de Ingeniería de Datos.*
