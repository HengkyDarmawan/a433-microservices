#!/bin/bash

# Membangun Docker image frontend dari Dockerfile (tanpa provenance & sbom agar diterima GHCR)
docker build --provenance=false --sbom=false -t ghcr.io/hengkydarmawan/karsajobs-ui:latest .

# Login ke GitHub Packages menggunakan token dari environment variable GHCR_TOKEN
echo "$GHCR_TOKEN" | docker login ghcr.io -u hengkydarmawan --password-stdin

# Mengunggah Docker image frontend ke GitHub Packages
docker push ghcr.io/hengkydarmawan/karsajobs-ui:latest
