#!/bin/bash -x
source ./setup.env
./hammerdbcli << EOF
# CONFIGURE PARAMETERS FOR TPC-H BENCHMARK
# --------------------------------------
dbset db pg
dbset bm tpc-h
# CONFIGURE POSTGRES HOST AND PORT
# --------------------------------------
diset connection pg_host $PGHOST
diset connection pg_port $PGPORT
# CONFIGURE TPC-H
# --------------------------------------
diset tpch pg_tpch_superuser postgres
diset tpch pg_tpch_superuserpass $PGPASSWORD
diset tpch pg_tpch_user postgres
diset tpch pg_tpch_pass $PGPASSWORD
diset tpch pg_tpch_dbase tpch
diset tpch pg_scale_fact $TPCH_SCALE
diset tpch pg_num_tpch_threads 1
diset tpch pg_refresh_on false
diset tpch pg_refresh_verbose false
diset tpch pg_degree_of_parallel 8
diset tpch pg_trickle_refresh 1000
diset tpch pg_tpch_tspace pg_default
diset tpch pg_tpch_gpcompat false
diset tpch pg_tpch_gpcompress false
diset tpch pg_cloud_query false
diset tpch pg_rs_compat false
diset tpch pg_update_sets 1
diset tpch pg_total_querysets 1
vuset vu 1
# logging
vuset logtotemp 1
vuset timestamps 0
vuset unique 0
# load tpc-h script and run benchmark
loadscript
# Warmup run
vurun
# Measurement run
vurun
# terminate when completed
waittocomplete
vudestroy
quit

EOF
