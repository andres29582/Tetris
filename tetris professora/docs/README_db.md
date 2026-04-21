MySQL persistence (SaveManagerJdbc)
===================================

Overview
--------
This project includes `SaveManagerJdbc` (a simple JDBC-based persistence helper) that stores:
- relational metadata (jogador_id, pontuacao, nivel, total_linhas, timestamps)
- a human-readable JSON snapshot (`estado_json`) and a Java-serialized BLOB (`estado_blob`) for fast restoration.

Setup (local MySQL)
-------------------
1. Create a database (example `tetris`):

   -- in MySQL
   CREATE DATABASE tetris CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

2. Create the table using the provided DDL:

   mysql -u USER -p tetris < sql/create_partida_table_mysql.sql

3. Download MySQL Connector/J and place it in `libs/` (PowerShell example):

   # Put this command in PowerShell (adjust version if desired)
   Invoke-WebRequest -Uri "https://repo1.maven.org/maven2/mysql/mysql-connector-java/8.0.34/mysql-connector-java-8.0.34.jar" -OutFile libs\mysql-connector-java-8.0.34.jar

Usage example (from Java code)
------------------------------
After adding the connector to your classpath, you can use `SaveManagerJdbc`:

```java
SaveManagerJdbc mgr = new SaveManagerJdbc(
    "jdbc:mysql://localhost:3306/tetris?useSSL=false&serverTimezone=UTC",
    "dbuser",
    "dbpass"
);
// Preferible: pasar también el nombre del jugador para que quede almacenado en la columna jogador_nome
long id = mgr.salvar(partida, "NombreDelJugador");
Partida restored = mgr.carregarUltimaParaNome("NombreDelJugador");
```

Notes & next steps
------------------
- The current loader prefers the Java-serialized BLOB for restoration. If you want full JSON-based restore, we can implement a JSON->Partida mapping (requires adding parsers or using a library like Gson/Jackson).
- For production use consider connection pooling (HikariCP), parameterized migrations (Flyway/Liquibase) and secure credential storage.
