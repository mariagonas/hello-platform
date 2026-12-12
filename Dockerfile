# Tahap build: gunakan image dasar Node.js versi LTS ringan
FROM node:20-alpine
 
# Tentukan working directory di dalam container
WORKDIR /app
 
# Salin file dependensi terlebih dahulu agar layer Docker di-cache
COPY package*.json ./
RUN npm install --production
 
# Salin seluruh kode aplikasi
COPY . .
 
# Informasi port (dokumentasi, tidak otomatis mem-publish)
EXPOSE 3000
 
# Perintah yang dijalankan saat container berjalan
CMD ["node", "app.js"]