#!/bin/bash
kubectl apply -f k8s/namespace.yml
kubectl apply -f k8s/mysql/
kubectl apply -f k8s/petclinic/
