# Postfix/Docker SMTP Server
This repository provides a Docker container hosting a very basic Postfix server for sending e-mails via SMTP.
It's a simple way to host your own internal SMTP server so you can receive mails sent out from your monitoring, ownCloud, HomeAssistant, ...
This container does not provide DKIM and is only recommended for internal e-mails!

## Setup
1) Download the 3 files (`Dockerfile`, `docker-compose.yml`, `resolv.conf`) to a new folder on your Docker host.
2) Create a Docker network which reflects the network you'll be using this container in.
3) Set the network name and container IP in your `docker-compose.yml`.
4) _Optional_: Set the DNS server in your `docker-compose.yml` **and** your `resolv.conf` files, if you want to use an internal DNS server (PiHole, Active Directory, ...).
5) Set `chmod 644 resolv.conf`! (Postfix won't work, if you don't do that.)
6) Replace the 5 `example.com` occurrences in your `Dockerfile` with your actual domain.
7) Set the SPF record on your domain to include the outgoing IP address of your container.
8) Start the Docker stack!
