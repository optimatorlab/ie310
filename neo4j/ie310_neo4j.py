"""Connection and display helpers for the IE 310 Neo4j notebooks.

Defaults match docker-compose.yml. To use a different address or login, set
IE310_DB_URL, IE310_DB_USER, or IE310_DB_PASSWORD before starting Jupyter.
"""
import os

import pandas as pd
from neo4j import GraphDatabase
from neo4j_viz.neo4j import from_neo4j

DB_URL = os.environ.get("IE310_DB_URL", "bolt://127.0.0.1:7687")
DB_USER = os.environ.get("IE310_DB_USER", "neo4j")
DB_PASSWORD = os.environ.get("IE310_DB_PASSWORD", "ie310neo4j")

driver = GraphDatabase.driver(DB_URL, auth=(DB_USER, DB_PASSWORD))


def check_connection():
    """Raise an error if the database is not reachable or the login is wrong."""
    driver.verify_connectivity()
    print(f"Connected to {DB_URL}")


def cypher(query, **params):
    """Run a Cypher query and return the result as a pandas DataFrame.

    Pass query values as keyword arguments and refer to them as $name in the query:
        cypher("MATCH (m:Movie) WHERE m.released > $year RETURN m.title", year=2000)
    """
    result = driver.execute_query(query, params)
    return pd.DataFrame([r.data() for r in result.records], columns=result.keys)


def show_graph(query, caption=None, **params):
    """Draw the nodes and relationships a Cypher query returns (interactive).

    Nodes are labelled with their `name` or `title` property; pass `caption="some_property"`
    to label them with a different property, or a list such as `caption=["first_name", "course_id"]`
    to use the first property each node has. The query must return nodes, relationships,
    or paths, for example:
        show_graph("MATCH p = (:Person)-[:ACTED_IN]->(:Movie) RETURN p LIMIT 20")
    """
    try:
        graph = from_neo4j(driver.execute_query(query, params))
    except ValueError as err:
        if "No graph entities" not in str(err):
            raise
        raise ValueError(
            "show_graph has nothing to draw: the query returned no rows, or only plain values "
            "such as m.title. Check that it matches something (try it with cypher() first) and "
            "that it returns whole nodes, relationships, or paths, for example RETURN p or RETURN m."
        ) from None
    keys = [caption] if isinstance(caption, str) else (caption or ["name", "title"])
    for node in graph.nodes:
        for key in keys:
            if node.properties.get(key) is not None:
                node.caption = str(node.properties[key])
                break
    return graph.render()
