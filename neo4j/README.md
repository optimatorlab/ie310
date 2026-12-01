# Neo4j Tutorial (IE 310)

A short unit on graph databases, for students who already finished the [MySQL classes](../mySQL/README.md). The unit is split into lessons that build on each other. You query the data with **Cypher** and work with the results in pandas.

| Lesson | Notebook | Graph | What you do |
|---|---|---|---|
| 1 | [`01_movies_graph.ipynb`](01_movies_graph.ipynb) | `movies` (15 movies, 39 people) | Nodes, relationships, Cypher reads and writes, multi-hop patterns, paths |
| 2 | [`02_school_graph.ipynb`](02_school_graph.ipynb) | `school` (12 students, 6 courses, 35 enrollments; loaded from MySQL) | Design the graph from the Class 1 tables, load it with pandas, ask the same questions in SQL and Cypher, and see where graphs win (multi-hop) and where SQL wins |

More lessons will follow, each in its own notebook with its own graph. Lesson 2 builds on Lesson 1 (the Cypher basics) and on the Class 1 `school` database. This folder has everything you need to get ready.

## Set up

1. **Install Neo4j with Docker:** [`INSTALL_docker.md`](INSTALL_docker.md). It runs next to the MySQL container without any conflict.
2. **Set up Python and Jupyter:** [`RUNNING_NOTEBOOKS.md`](RUNNING_NOTEBOOKS.md).
3. Open `01_movies_graph.ipynb` and run it from the top. It loads the movies graph itself (the same load the install guide does with one command) and checks the connection.
4. **Lesson 2 only:** MySQL must be running too, with the `school` database from Class 1 ([`../mySQL/README.md`](../mySQL/README.md)). Both databases run side by side. Lesson 2 reads the school tables from MySQL and loads its own `Student` and `Course` nodes into Neo4j, next to the movies graph (different labels, so Lesson 1's data is never touched).

## Login used throughout

| Setting | Value |
|---|---|
| Bolt address (Python) | `bolt://127.0.0.1:7687` |
| Neo4j Browser (optional) | <http://localhost:7474> |
| User | `neo4j` |
| Password | `ie310neo4j` |

Lesson 2 also logs in to MySQL as `student` / `student` at `mysql+pymysql://student:student@127.0.0.1:3306/school` (the Class 1 login). To change it, set `IE310_MYSQL_URL` (see `RUNNING_NOTEBOOKS.md`).

These are throwaway credentials for databases that only your own computer can reach. Never reuse them for anything real.

## Files

```
neo4j/
  docker-compose.yml        Docker setup (Neo4j Community + Graph Data Science plugin)
  01_movies_graph.ipynb     Lesson 1 notebook
  02_school_graph.ipynb     Lesson 2 notebook (needs MySQL as well)
  cypher/movies.cypher      the Lesson 1 movies graph (safe to re-run)
  ie310_neo4j.py            helpers used by the notebooks: cypher() and show_graph()
  requirements.txt          Python packages
```
