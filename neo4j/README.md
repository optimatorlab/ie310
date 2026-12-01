# Neo4j Tutorial (IE 310)

A short unit on graph databases, for students who already finished the [MySQL classes](../mySQL/README.md). The unit is split into lessons that build on each other. You query the data with **Cypher** and work with the results in pandas.

| Lesson | Notebook | Graph | What you do |
|---|---|---|---|
| 1 | [`01_movies_graph.ipynb`](01_movies_graph.ipynb) | `movies` (15 movies, 39 people) | Nodes, relationships, Cypher reads and writes, multi-hop patterns, paths |

More lessons will follow, each in its own notebook with its own graph. This folder has everything you need to get ready.

## Set up

1. **Install Neo4j with Docker:** [`INSTALL_docker.md`](INSTALL_docker.md). It runs next to the MySQL container without any conflict.
2. **Set up Python and Jupyter:** [`RUNNING_NOTEBOOKS.md`](RUNNING_NOTEBOOKS.md).
3. Open `01_movies_graph.ipynb` and run it from the top. It loads the movies graph itself (the same load the install guide does with one command) and checks the connection.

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
  01_movies_graph.ipynb     Lesson 1 notebook
  cypher/movies.cypher      the Lesson 1 movies graph (safe to re-run)
  ie310_neo4j.py            helpers used by the notebooks: cypher() and show_graph()
  requirements.txt          Python packages
```
