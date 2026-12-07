#!/bin/bash

set -eux

rm -rf .github
git commit -a -m "Deleted .github folder"

rm -f receiver/prometheusreceiver/config_test.go
git commit -a -m "Deleted receiver/prometheusreceiver/config_test.go"

rm -rf receiver/prometheusreceiver/internal/apiserver
git commit -a -m "Delete API server"

rm -f receiver/prometheusreceiver/factory_test.go
rm -f receiver/prometheusreceiver/metricsreceiver_api_server_test.go
rm -f receiver/prometheusreceiver/metrics_receiver_config_pointer_test.go
git commit -a -m "[receiver/prometheusreceiver] Delete tests that require API server"

git apply ../remove-prometheus-bloatware.patch
git commit -a -m "Removed prometheus bloatware (k8s and api server)"
