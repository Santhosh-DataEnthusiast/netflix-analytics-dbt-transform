# 🎬 Netflix Analytics – DBT Transform

This project demonstrates an end-to-end **Data Analytics Pipeline** for Netflix data — from raw S3 ingestion to Snowflake, dbt transformations, and Power BI dashboarding.

![Netflix Dashboard](/Images/Dashboard.png)


## 🧩 Project Architecture

**Tech Stack:**
- 🧱 **Snowflake** – Data Warehouse
- ⚙️ **dbt** – Data Transformation (staging, marts, aggregation)
- 📊 **Power BI** – Dashboard & Visualization
- ☁️ **AWS S3** – Raw data storage

![Netflix Dashboard](/Images/VSCode_DBT.png)


## 📂 Data Pipeline Flow

**S3 → Snowflake Staging → dbt Transformations → Aggregated Tables → Power BI Dashboard**

![Netflix Dashboard](/Images/Snowflake.png)


## 🧱 DBT Models used for Dashboard

| Model | Description |
|--------|-------------|
| `DIM_MOVIES` | Movie metadata (title, release year, genre) |
| `DIM_USERS` | Netflix users who rated movies |
| `DIM_GENOME_TAGS` | Tag data for movie attributes |
| `AGG_MOVIE_RATINGS` | Aggregated ratings per movie |
| `AGG_GENRE_PERFORMANCE` | Genre-level metrics (avg rating, total ratings) |

---

## 📊 Dashboard Layout

![Netflix Dashboard](/Images/Dashboard.png)

**Key Insights:**
- 🎬 **27K Movies**
- 👥 **138K Users**
- ⭐ **3.13 Avg Rating**
- 🎭 **5.00 Top Genre Rating**

### Visuals:
1. **Top Row KPIs:** Total Movies, Users, Avg Rating, Top Genre Rating  
2. **Bar Chart:** Top 10 Movies by Avg Rating  
3. **Pie Chart:** Movie Share by Genre  

---

## 🧠 Insights & Learnings
- dbt modular modeling for large datasets.
- Optimized aggregations (`FCT_RATINGS`, `FCT_GENOME_SCORES`, `MART_MOVIE_RELEASES`).
- Power BI metrics and DAX for dynamic measures.
- Clear Netflix-style UI for storytelling.
