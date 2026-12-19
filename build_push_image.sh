#!/bin/bash

# 1. Membuat Docker image dari Dockerfile dengan nama item-app dan tag v1
docker build -t item-app:v1 .

# 2. Menampilkan daftar Docker image yang ada di lokal
docker images

# 3. Memberikan tag baru sesuai format GitHub Packages
docker tag item-app:v1 ghcr.io/hengkydarmawan/item-app:v1

# 4. Login ke GitHub Packages menggunakan environment variable GHCR_TOKEN
echo "$GHCR_TOKEN" | docker login ghcr.io -u hengkydarmawan --password-stdin

# 5. Mengunggah Docker image ke GitHub Packages
docker push ghcr.io/hengkydarmawan/item-app:v1
