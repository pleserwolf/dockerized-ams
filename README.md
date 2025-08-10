# dockerized-ams

This repository provides a Docker setup to enable HPE iLO monitoring with AMS (Agentless Management Service Daemon) on hosts where amsd cannot or should not be run natively. The setup was tested in August 2025 on an HPE Microserver Gen10 Plus and with TrueNAS Scale 25.04.2.1.

## Features
The main benefit of AMS is that it reports the logical network config to iLO, i.e. IP addresses and other info.

## Requirements
The container must be run in **privileged mode** and with **host networking**. I use it with the native "Apps" feature of TrueNAS Scale.

## Build & Deployment
I build the image on a macOS system, but it will work in other setups.

### Manual build

```fish
docker build --platform linux/amd64 --network=host -t <your-image> .
```

### Start the container

```fish
docker run --privileged --network=host --name ams -d <your-image>
```