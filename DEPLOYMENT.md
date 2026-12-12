# Deployment Workflow - hello-platform

## 1. Prasyarat
- Docker Desktop (atau Docker Engine) terpasang
- Akun Docker Hub (`rindi02`) dengan akses push ke repositori `hello-platform`
- Akses server target (pada praktik: mesin lokal Windows)

## 2. Build Image
```bash
docker build -t rindi02/hello-platform:v1.0.0 .
```

## 3. Push ke Registry
```bash
docker login -u rindi02
docker push rindi02/hello-platform:v1.0.0
docker tag rindi02/hello-platform:v1.0.0 rindi02/hello-platform:latest
docker push rindi02/hello-platform:latest
```

## 4. Deploy di Server Target
```bash
docker pull rindi02/hello-platform:v1.0.0
docker run -d -p 3000:3000 --name hello-app rindi02/hello-platform:v1.0.0
```

## 5. Verifikasi & Health Check
- Cek endpoint utama: `http://localhost:3000`
- Cek endpoint health check: `http://localhost:3000/health` (respons: `OK`)

## 6. Rollback (Jika Terjadi Masalah)
```bash
docker stop hello-app && docker rm hello-app
docker run -d -p 3000:3000 --name hello-app rindi02/hello-platform:v1.0.0
```

## 7. Otomasi CI/CD (GitHub Actions)
- Setiap perubahan yang di-push ke branch `main` pada repositori GitHub (`mariagonas/hello-platform`) akan otomatis memicu workflow `.github/workflows/ci.yml` untuk mem-build dan mengunggah image terbaru ke Docker Hub.
-