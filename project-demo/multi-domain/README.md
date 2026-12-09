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


Install Multi Domain (Linux-Nginx-MariaDB-PHP)
---------------------------------------------------

```
sudo docker compose -f project-demo/multi-domain/docker-compose.yml up -d
```

```
http://[IP ADDRESS] << Demo. Nginx v1.31.10-alpine3.24 (balancer -> main.demo.com)

http://[IP ADDRESS]/info.php << Demo. PHP v8.5.13 (FPM) 

http://127.0.0.1:8080 << Demo. PhpMyAdmin v5.2.3 (this machine only)
```


Domains (balancer on port 80)
---------------------------------------------------

The `balance` container (nginx, port 80) sends each request to the site
container named by its Host header, over the Docker network. Any other
name, or the bare IP address, goes to main.demo.com.

```
http://main.demo.com  << main  container (also on port 8000)
http://site1.demo.com << site1 container (also on port 8001)
http://site2.demo.com << site2 container (also on port 8002)
http://site3.demo.com << site3 container (also on port 8003)
```

Point the names at the server in `/etc/hosts`
(`C:\Windows\System32\drivers\etc\hosts` on Windows):

```
[IP ADDRESS] main.demo.com site1.demo.com site2.demo.com site3.demo.com
```

Or test without a hosts entry:

```
curl -H 'Host: site1.demo.com' http://[IP ADDRESS]/info.php
```

Without the names, the sites are also reachable by path:
`http://[IP ADDRESS]/site1/`, `/site2/`, `/site3/`.

Each domain has its own file in `balance/vhosts/`. To add one, copy
`site1.demo.com.conf`, change the domain and the service name, and add
the service to `depends_on` of `balance` in `docker-compose.yml`.
