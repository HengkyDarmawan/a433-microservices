# Menggunakan base image resmi Node.js versi 14
FROM node:14

# Menentukan direktori kerja utama di dalam container yaitu /app
WORKDIR /app

# Menyalin seluruh berkas source code dari lokal ke direktori /app di dalam container
COPY . .

# Mengatur mode aplikasi ke production dan mengarahkan host database ke container item-db
ENV NODE_ENV=production DB_HOST=item-db

# Menginstal dependencies khusus production lalu menjalankan proses build aplikasi
RUN npm install --production --unsafe-perm && npm run build

# Membuka port 8080 agar aplikasi di dalam container bisa diakses
EXPOSE 8080

# Menjalankan server aplikasi saat container mulai berjalan
CMD ["npm", "start"]
