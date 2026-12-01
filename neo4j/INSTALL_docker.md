# Install Neo4j with Docker

This works like the [MySQL install](../mySQL/INSTALL_docker.md): Docker runs Neo4j in an isolated "container", nothing else is installed on your computer, and you can wipe it with one command. The Neo4j and MySQL containers can run at the same time.

**Requirements:** Docker (see step 1 of the MySQL guide if you have not installed it yet), about 2 GB of free disk space, 4 GB of RAM, and an internet connection the first time you start (it downloads the image and the Graph Data Science plugin).

## 1. Start Neo4j

In a terminal, go to this `neo4j` folder (the one containing `docker-compose.yml`) and run:

```
docker compose up -d
```

The first run downloads the Neo4j image (a few hundred MB) and the Graph Data Science plugin. Check progress with:

```
docker compose ps
```

Wait until the `STATUS` column says **healthy**, which can take a minute or two. Then test the login and the plugin:

```
docker compose exec neo4j cypher-shell -u neo4j -p ie310neo4j "RETURN gds.version();"
```

You should see a version number such as `"2026.10.2"`.

## 2. Load the movies graph (Lesson 1)

```
docker compose exec neo4j cypher-shell -u neo4j -p ie310neo4j -f /cypher/movies.cypher
```

It prints nothing much when it works. Check it:

```
docker compose exec neo4j cypher-shell -u neo4j -p ie310neo4j "MATCH (n) RETURN labels(n) AS label, count(*) AS n;"
```

You should see 15 `Movie` nodes and 39 `Person` nodes. It is safe to run the load command again; it never creates duplicates.

## 3. Everyday commands

| Task | Command |
|---|---|
| Start (after a reboot, etc.) | `docker compose up -d` |
| Stop (keeps your data) | `docker compose stop` |
| Open a Cypher prompt | `docker compose exec neo4j cypher-shell -u neo4j -p ie310neo4j` |
| See logs | `docker compose logs neo4j` |
| **Reset everything** to a clean state | `docker compose down -v`, `docker compose up -d`, then load the movies graph again |

## 4. Optional: Neo4j Browser

Open <http://localhost:7474> and sign in with user `neo4j`, password `ie310neo4j` (leave the connection URL as it is, unless you moved Bolt to 7688 as described below; then use `bolt://localhost:7688`). Browser draws query results as a graph and is handy for exploring. The notebooks do not need it.

## Troubleshooting

| Symptom | Fix |
|---|---|
| `Cannot connect to the Docker daemon` / `docker: command not found` | Docker Desktop isn't running (or isn't installed). Open it and wait. |
| `port is already allocated` / `address already in use` for 7474 or 7687 | Another Neo4j is running on your computer. Stop it, or change `"127.0.0.1:7687:7687"` in `docker-compose.yml` to `"127.0.0.1:7688:7687"` and use `bolt://127.0.0.1:7688` in the notebook (see [`RUNNING_NOTEBOOKS.md`](RUNNING_NOTEBOOKS.md)). Do the same for 7474 if that is the one in use. |
| Status stays `starting` for several minutes | Run `docker compose logs neo4j` and look for errors. The first start needs internet to download the plugin. Try `docker compose down -v`, then `up -d` again. |
| `Unknown function 'gds.version'` or `Unknown procedure` | The plugin did not download. Check your internet connection, then run `docker compose down -v` and `docker compose up -d`. |
| `The client is unauthorized due to authentication failure` | Wrong user or password. Use `neo4j` / `ie310neo4j`. If the volume was created with a different password, run `docker compose down -v` then `up -d`. |
| Lesson queries return nothing | The graph isn't loaded. Run the load command in step 2. |
| Windows: `error during connect` right after install | Restart the computer, open Docker Desktop, and wait for it to finish starting. |
