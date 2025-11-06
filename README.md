# GHCR (GitHub Container Registry) Test Projesi

Bu proje, GitHub Container Registry'yi kullanmayı öğrenmek için basit bir örnek uygulamadır.

## Gereksinimler

- Docker kurulu olmalı
- GitHub hesabı
- GitHub Personal Access Token (PAT) - `write:packages` ve `read:packages` izinleriyle

## Personal Access Token (PAT) Oluşturma

1. GitHub'da Settings > Developer settings > Personal access tokens > Tokens (classic) sayfasına gidin
2. "Generate new token" > "Generate new token (classic)" seçeneğini seçin
3. Token'a bir isim verin (örn: "GHCR Access")
4. Şu izinleri seçin:
   - `write:packages` - paket yükleme için
   - `read:packages` - paket okuma için
   - `delete:packages` - paket silme için (opsiyonel)
5. Token'ı oluşturun ve güvenli bir yerde saklayın

## GHCR'ye Giriş Yapma

```bash
# Token'ınızı kullanarak giriş yapın
echo YOUR_PAT_TOKEN | docker login ghcr.io -u YOUR_GITHUB_USERNAME --password-stdin
```

## Docker Image'ini Build Etme

```bash
# Image'i build edin
docker build -t ghcr.io/YOUR_GITHUB_USERNAME/ghcr-test:latest .

# Veya versiyon tag'i ile
docker build -t ghcr.io/YOUR_GITHUB_USERNAME/ghcr-test:v1.0.0 .
```

## GHCR'ye Push Etme

```bash
# Latest tag ile push
docker push ghcr.io/YOUR_GITHUB_USERNAME/ghcr-test:latest

# Versiyon tag'i ile push
docker push ghcr.io/YOUR_GITHUB_USERNAME/ghcr-test:v1.0.0
```

## Image'i Pull Etme ve Çalıştırma

```bash
# Image'i pull edin
docker pull ghcr.io/YOUR_GITHUB_USERNAME/ghcr-test:latest

# Container'ı çalıştırın
docker run -d -p 5000:5000 --name ghcr-test ghcr.io/YOUR_GITHUB_USERNAME/ghcr-test:latest
```

## Uygulamayı Test Etme

```bash
# Ana endpoint'i test edin
curl http://localhost:5000

# Health check endpoint'i
curl http://localhost:5000/health
```

## GitHub'da Package'i Public Yapma

1. GitHub profilinize gidin
2. Packages sekmesine tıklayın
3. Package'inizi seçin
4. Package settings'e gidin
5. "Change visibility" seçeneğinden "Public" seçin

## Faydalı Docker Komutları

```bash
# Çalışan container'ları görüntüleme
docker ps

# Container loglarını görüntüleme
docker logs ghcr-test

# Container'ı durdurma
docker stop ghcr-test

# Container'ı silme
docker rm ghcr-test

# Local image'leri listeleme
docker images

# Image'i silme
docker rmi ghcr.io/YOUR_GITHUB_USERNAME/ghcr-test:latest
```

## Otomatik Build Script Kullanma

`build-and-push.sh` script'ini kullanabilirsiniz:

```bash
# Script'e çalıştırma izni verin
chmod +x build-and-push.sh

# Script'i çalıştırın
./build-and-push.sh YOUR_GITHUB_USERNAME v1.0.0
```

## GitHub Actions ile Otomatik Deployment

GitHub Actions kullanarak her push'ta otomatik olarak GHCR'ye image yükleyebilirsiniz. Örnek workflow için `.github/workflows/docker-publish.yml` dosyasını inceleyin.
