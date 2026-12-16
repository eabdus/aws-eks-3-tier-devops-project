<h1>blogger test</h1>

#### Install Sealed-secret controller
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
### Create account mongodb atlas (link: https://www.mongodb.com/)
1. Create account
2. Choose free plan
3. Save "user and "password"
4. Create databases
5. Copy "URL" that will be use to connection on secret kubernetes
6. Go to "Network Access" menu and add IP to database access
