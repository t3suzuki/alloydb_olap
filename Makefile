run:
	sudo docker run --name alloydb -v $(PWD)/data:/var/lib/postgresql/data -e POSTGRES_PASSWORD=postgres -d google/alloydbomni
