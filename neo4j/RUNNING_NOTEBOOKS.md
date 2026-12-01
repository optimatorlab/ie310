# Run the notebooks

You need Python 3.11+ and Jupyter. Create a separate virtual environment named `venv` inside this `neo4j` folder (step 1) rather than reusing the one from the MySQL notebooks. That one may be on Python 3.10 (these packages need 3.11+), and installing these pinned versions could change package versions the MySQL notebooks rely on.

## 1. Create a virtual environment (once)

In a terminal, in this `neo4j` folder:

**macOS / Linux**
```
python3 -m venv venv
source venv/bin/activate
```
**Windows (PowerShell)**
```
python -m venv venv
venv\Scripts\Activate.ps1
```
(If PowerShell refuses to run the script, run `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned` once, or use Command Prompt and `venv\Scripts\activate.bat`.)

## 2. Install the packages (once)

```
pip install -r requirements.txt
```

This installs `jupyterlab`, `pandas`, `neo4j` (the official Python driver), and `neo4j-viz` (draws interactive graphs in the notebook). For Lesson 2 it also installs `sqlalchemy`, `pymysql`, and `cryptography`, which let pandas read the MySQL `school` database. The versions in `requirements.txt` are the versions pinned for this course.

## 3. Start Jupyter

Make sure Neo4j is running and the movies graph is loaded (see the install guide). **Lesson 2 also needs MySQL running** with the `school` database loaded (Class 1: [`../mySQL/README.md`](../mySQL/README.md)). The two Docker containers run side by side. Then, in the `neo4j` folder with your environment activated:

```
jupyter lab
```

Open the lesson notebook and run the cells top to bottom (Shift+Enter). Start Jupyter from this folder: the notebooks import `ie310_neo4j.py`, which lives here.

(VS Code also works: open the notebook and pick the `venv` Python as the kernel.)

## What the notebooks use

```python
from ie310_neo4j import check_connection, cypher, show_graph

check_connection()                                    # prints "Connected to ..." if all is well
cypher("MATCH (m:Movie) RETURN m.title, m.released")  # returns a pandas DataFrame
show_graph("MATCH p = (:Person)-[:ACTED_IN]->(:Movie) RETURN p LIMIT 20")  # draws a graph
```

## Connection settings

The notebooks connect to `bolt://127.0.0.1:7687` as `neo4j` / `ie310neo4j`. To use a different address or login, set these environment variables **before** starting Jupyter:

* macOS / Linux: `export IE310_DB_URL="bolt://127.0.0.1:7688"`
* Windows PowerShell: `$env:IE310_DB_URL = "bolt://127.0.0.1:7688"`

`IE310_DB_USER` and `IE310_DB_PASSWORD` work the same way.

Lesson 2 also connects to MySQL, by default at `mysql+pymysql://student:student@127.0.0.1:3306/school` (the Class 1 login). Neo4j already uses `IE310_DB_URL`, so the MySQL address has its own variable, `IE310_MYSQL_URL`:

* macOS / Linux: `export IE310_MYSQL_URL="mysql+pymysql://student:student@127.0.0.1:3307/school"`
* Windows PowerShell: `$env:IE310_MYSQL_URL = "mysql+pymysql://student:student@127.0.0.1:3307/school"`

## If the graph drawing does not appear

`show_graph` needs a browser that can run JavaScript, which JupyterLab and VS Code both do. If the drawing stays blank, you can draw small results with networkx and matplotlib instead:

```
pip install networkx matplotlib
```

```python
import networkx as nx
import matplotlib.pyplot as plt

df = cypher("MATCH (p:Person)-[:ACTED_IN]->(m:Movie) RETURN p.name AS actor, m.title AS movie LIMIT 20")
G = nx.from_pandas_edgelist(df, "actor", "movie", create_using=nx.DiGraph)
nx.draw(G, with_labels=True, node_size=600, font_size=8)
plt.show()
```

## Troubleshooting

| Symptom | Fix |
|---|---|
| `ServiceUnavailable` / `Couldn't connect to 127.0.0.1:7687` | Neo4j isn't running, or the wrong port. Docker: `docker compose ps`. |
| `AuthError: The client is unauthorized due to authentication failure` | Wrong login. Docker: `docker compose down -v` then `up -d`. |
| `ModuleNotFoundError: No module named 'ie310_neo4j'` | Jupyter was not started from the `neo4j` folder. Stop it and run `jupyter lab` there. |
| `ModuleNotFoundError` for anything else | Run the `pip install` line above in the **same** environment Jupyter uses. |
| Queries run but return an empty table | The movies graph isn't loaded. See step 2 of the install guide. |
| Lesson 2: `OperationalError: (2003) Can't connect to MySQL server` | MySQL isn't running, or the wrong port. Start it (see `../mySQL/README.md`), or set `IE310_MYSQL_URL`. |
| Lesson 2: `(1045) Access denied for user 'student'` or `(1049) Unknown database 'school'` | The Class 1 setup is incomplete. See the MySQL troubleshooting table in `../mySQL/RUNNING_NOTEBOOKS.md`. |
| `pip` says no matching version | Your Python is older than 3.11. Install a newer Python and redo step 1. |
