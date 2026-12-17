# blogger test

## 1.AWS CLI configuration
- Create IAM with pollicy "AdministratorAccess"
- Create access keys and save
- Login aws CLI with command
```
aws configure
```

## 2.Terraform install & configuration

```
wget -O - https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(grep -oP '(?<=UBUNTU_CODENAME=).*' /etc/os-release || lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
sudo apt update && sudo apt install terraform
```
Note : above use it for ubuntu, if you use different operating system, you can check the documentation for instalation (https://developer.hashicorp.com/terraform/install)
- verify installation
```
terraform -v
``` 
- Initialize Installation
```
terraform init
```
## 3.Install Kubernetes
### Install Sealed-secret controller
```
helm repo add sealed-secrets https://bitnami.github.io/sealed-secrets
helm repo update sealed-secrets
helm install sealed-secrets-controller sealed-secrets/sealed-secrets --namespace kube-system
```

### Install Kubeseal CLI
```
KUBESEAL_VERSION='0.41.2'  
curl -OL "https://github.com/bitnami-labs/sealed-secrets/releases/download/v${KUBESEAL_VERSION:?}/kubeseal-${KUBESEAL_VERSION:?}-linux-amd64.tar.gz"
tar -xvzf kubeseal-${KUBESEAL_VERSION:?}-linux-amd64.tar.gz kubeseal
sudo install -m 755 kubeseal /usr/local/bin/kubeseal
```
## 4.Create account mongodb atlas (link: https://www.mongodb.com/)
a. Create account
b. Choose free plan
c. Save "user and "password" and "URL" that will be use to connection on secret kubernetes
d. Create databases
e. Go to "Network Access" menu and add IP to database access

## 5.Jenkins install and configuration
#### Update repositories linux & install OpenJDK21
```
sudo apt update
sudo apt install fontconfig openjdk-21-jre
java -version
```
Note : if you use another linux debian based or operating systems, you can check documentation for the instalation (https://www.jenkins.io/doc/book/installing/)
#### Install jenkins
```
sudo wget -O /etc/apt/keyrings/jenkins-keyring.asc \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc]" \
  https://pkg.jenkins.io/debian-stable binary/ | sudo tee \
  /etc/apt/sources.list.d/jenkins.list > /dev/null
sudo apt update
sudo apt install jenkins
```
#### Initial setup jenkins
1. Get admin password
```
sudo cat /var/lib/jenkins/secrets/initialAdminPassword
```
2. Access jenkins
- Open http://your-public-ip:8080 on browser
- Enter admin password
- Install suggested plugins
- Create admin user
3. Jenkins plugin necessary
4. Jenkins add secret
5. Jenkins pipeline setup


## 6.ArgoCD setup
a. Create namespace and install argocd
```
kubectl create namespace argocd
kubectl apply -n argocd --server-side --force-conflicts -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml

```
b. Change service type to accessible with Loadbalancer
```
kubectl patch svc argocd-server -n argocd -p '{"spec": {"type": "LoadBalancer"}}'
```
c. Access argocd
- User : admin
- Get password
```
kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d; echo
```
## 7.Setup Slack
