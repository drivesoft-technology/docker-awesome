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


Install MySQL v8.4.13.1 + PhpMyAdmin v5.2.3
---------------------------------------------------

```
sudo docker compose -f docker-compose/mysql-example/docker-compose.yml up -d
```

```
http://127.0.0.1:8080 << Demo. PhpMyAdmin v5.2.3 (this machine only)
```