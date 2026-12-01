# Neo4j Tutorial (IE 310)

A short unit on graph databases, for students who already finished the [MySQL classes](../mySQL/README.md). The unit is split into lessons that build on each other. You query the data with **Cypher** and work with the results in pandas.

| Lesson | Graph | What you do |
|---|---|---|
| 1 | `movies` (15 movies, 39 people) | Nodes, relationships, and your first Cypher queries |
| 2 | school graph | The Class 1 school data as a graph, compared with the SQL version |
| 3 | Citi Bike graph | Stations as nodes, one weighted `ROUTE` relationship per start/end pair; graph algorithms |

The lesson notebooks are handed out as the unit progresses. This folder has everything you need to get ready.

## Set up

1. **Install Neo4j with Docker:** [`INSTALL_docker.md`](INSTALL_docker.md). It runs next to the MySQL container without any conflict.
2. **Set up Python and Jupyter:** [`RUNNING_NOTEBOOKS.md`](RUNNING_NOTEBOOKS.md).
3. Load the movies graph (one command, in the install guide) and run the connection cell in the notebook.

## Login used throughout

| Setting | Value |
|---|---|
| Bolt address (Python) | `bolt://127.0.0.1:7687` |
| Neo4j Browser (optional) | <http://localhost:7474> |
| User | `neo4j` |
| Password | `ie310neo4j` |

These are throwaway credentials for a database that only your own computer can reach. Never reuse them for anything real.

## Files

```
neo4j/
  docker-compose.yml        Docker setup (Neo4j Community + Graph Data Science plugin)
  cypher/movies.cypher      the Lesson 1 movies graph (safe to re-run)
  ie310_neo4j.py            helpers used by the notebooks: cypher() and show_graph()
  requirements.txt          Python packages
```
