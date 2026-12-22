# Menggunakan base image Node.js versi LTS yang ringan (alpine)
FROM node:18-alpine

# Menentukan direktori kerja di dalam container
WORKDIR /app

# Menyalin file package.json dan package-lock.json untuk instalasi dependency
COPY package*.json ./

# Menginstal semua dependency Node.js
RUN npm install --production

# Menyalin seluruh source code aplikasi ke dalam container
COPY . .

# Mengekspos port 3001 sesuai konfigurasi shipping-service
EXPOSE 3001

# Menjalankan aplikasi shipping-service saat container aktif
CMD ["node", "index.js"]
