
run:
	docker run --name alloydb16a -p $(PGPORT):5432 -v $(PWD)/data:/var/lib/postgresql/data -e POSTGRES_PASSWORD=$(PGPASSWORD) -d google/alloydbomni:16

psql:
	psql -h $(PGHOST) -U postgres -p $(PGPORT)

check:
	psql -h $(PGHOST) -U postgres -p $(PGPORT) -d tpch -c "SELECT * from g_columnar_relations;"

config:
	uname -a
	cat /proc/sys/kernel/numa_balancing
	cat /proc/sys/kernel/numa_balancing_promote_rate_limit_MBps
	cat /sys/devices/system/node/node0/hugepages/hugepages-2048kB/nr_hugepages
	cat /sys/kernel/mm/transparent_hugepage/enabled
