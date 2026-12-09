Getting started for Docker Engine CE (Free Version)
---------------------------------------------------

```
sudo mkdir -p /build && cd /build

sudo apt-get install git -y

sudo git clone https://github.com/drivesoft-technology/docker-awesome.git

cd /build/docker-awesome
```


Install Docker Engine CE + Docker Compose plugin (Free Version)
---------------------------------------------------

```
bash docker-install/install-docker-engine-on-ubuntu22.sh
```


Install Layer 4 Load Balancing (Load + Server + DB)
---------------------------------------------------

```
sudo docker compose -f project-demo/load-balancing-layer-4/docker-compose.yml up -d
```

```
http://[IP ADDRESS] << Demo. Nginx v1.31.10-alpine3.24

http://127.0.0.1:8000 << Demo. HAProxy Status v3.4.9-alpine (this machine only)

http://[IP ADDRESS]/info.php << Demo. PHP v8.5.13 (FPM) 
```
