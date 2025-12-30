HOST_PORT=4321

run:
	docker run --name alloydb -p $(HOST_PORT):5432 -v $(PWD)/data:/var/lib/postgresql/data -e POSTGRES_PASSWORD=postgres -d google/alloydbomni

psql:
	psql -h localhost -U postgres -p $(HOST_PORT)
