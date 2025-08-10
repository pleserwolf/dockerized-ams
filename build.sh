#!/bin/bash
docker build --platform linux/amd64 --network=host -t philippleserwolf/ams .
docker push philippleserwolf/ams:latest
