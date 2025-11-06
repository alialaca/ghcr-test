#!/bin/bash

# GHCR Build ve Push Script'i
# Kullanım: ./build-and-push.sh GITHUB_USERNAME VERSION

set -e

# Renk kodları
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Parametreleri kontrol et
if [ $# -lt 1 ]; then
    echo -e "${RED}Hata: GitHub kullanıcı adı gerekli${NC}"
    echo "Kullanım: $0 GITHUB_USERNAME [VERSION]"
    exit 1
fi

GITHUB_USERNAME=$1
VERSION=${2:-"latest"}
IMAGE_NAME="ghcr-test"
FULL_IMAGE_NAME="ghcr.io/${GITHUB_USERNAME}/${IMAGE_NAME}"

echo -e "${BLUE}=== GHCR Build ve Push ===${NC}"
echo -e "GitHub Kullanıcı Adı: ${GREEN}${GITHUB_USERNAME}${NC}"
echo -e "Version: ${GREEN}${VERSION}${NC}"
echo -e "Image: ${GREEN}${FULL_IMAGE_NAME}:${VERSION}${NC}"
echo ""

# Docker image'ini build et
echo -e "${BLUE}[1/3] Docker image build ediliyor...${NC}"
docker build -t ${FULL_IMAGE_NAME}:${VERSION} .

# Latest tag'i de ekle (eğer version belirtilmişse)
if [ "$VERSION" != "latest" ]; then
    echo -e "${BLUE}[2/3] Latest tag ekleniyor...${NC}"
    docker tag ${FULL_IMAGE_NAME}:${VERSION} ${FULL_IMAGE_NAME}:latest
else
    echo -e "${BLUE}[2/3] Latest tag zaten mevcut, atlanıyor...${NC}"
fi

# GHCR'ye push et
echo -e "${BLUE}[3/3] GHCR'ye push ediliyor...${NC}"
docker push ${FULL_IMAGE_NAME}:${VERSION}

if [ "$VERSION" != "latest" ]; then
    docker push ${FULL_IMAGE_NAME}:latest
fi

echo ""
echo -e "${GREEN}✓ Başarıyla tamamlandı!${NC}"
echo ""
echo -e "Image'i çalıştırmak için:"
echo -e "${BLUE}docker run -d -p 5000:5000 ${FULL_IMAGE_NAME}:${VERSION}${NC}"
echo ""
echo -e "Package'inizi GitHub'da görmek için:"
echo -e "${BLUE}https://github.com/${GITHUB_USERNAME}?tab=packages${NC}"
