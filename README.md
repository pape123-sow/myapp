# README du projet
Ce projet consiste à déployer l’application Spring PetClinic sur un cluster Kubernetes
(Minikube) selon une architecture comprenant :
- Une application Spring Boot hautement disponible
- Une base de données MySQL avec stockage persistant
- Une configuration sécurisée via Secrets et ConfigMaps
- Un monitoring basique

# Notre systeme a les options suivantes sur les prerequis
Docker version 28.1.1, build 4eba377
 java -version  :openjdk version "17.0.15" 2025-04-15
git --version
git version 2.25.1

## Structure du projet
k8s/
 ├── mysql/
 ├── petclinic/
docs/
 ├── architecture.md et read.md
 └── screenshots/


#Lancement Dockerfile

docker build -t petcldocker ps
docker logs petclinic-testapp:1.0 .
docker run -d -p 8080:8080 --name petclinic-test petclinic-app:1.0
http://localhost:8080
 acces a la plateforme avec succés

# Déploiement

#  Démarrer Minikube
minikube start

# Déployer l’infrastructure Kubernetes
./scripts/deploy.sh
kubectl apply -f k8s/namespace.yaml
kubectl apply -f k8s/mysql/
kubectl apply -f k8s/petclinic/

# Accès à l’application
minikube service petclinic -n petclinic 192.168.49.2:31620

#Deploiement Ingress :

http://petclinic.local
 
# Commandes de vérification des pods k8s
kubectl get pods -n petclinic
kubectl get svc -n petclinic
kubectl get pvc -n petclinic
kubectl logs petclinic-79968888ff-jwl2p -n petclinic il s'agit du pod petclinic-service
kubectl top pods -n petclinic
kubectl describe petclinic-79968888ff-jwl2p  -n petclinic

# Realisation hpa , script et ingress
- HPA (Horizontal Pod Autoscaler)
- Ingress 
kubectl apply -f petclinic-ingress.yml
- Scripts d’automatisation

Monitoring

Metrics Server activé
Activer l’addon Metrics Server
minikube addons enable metrics-server
kubectl get pods -n kube-system | grep metrics
Vérifier les métriques des pods 
kubectl top pods -n petclinic

Accès au dashboard Kubernetes
minikube dashboard
Validation

Application accessible

Données persistantes après redémarrage

Résilience Kubernetes validée 

# CI/CD Pipeline
Un pipeline CI/CD a été mis en place avec GitHub Actions.
l’application est buildée avec Maven
une image Docker est générée
l’image est poussée sur Docker Hub

Technologies utilisées :
- GitHub Actions
- Docker
- Docker Hub

# GitOps ci cd k8s
Le projet utilise une approche GitOps avec Argo CD.
Les manifests Kubernetes sont stockés dans un repository dédié.
Toute modification déclenche automatiquement un déploiement sur le cluster
sans intervention manuelle.



