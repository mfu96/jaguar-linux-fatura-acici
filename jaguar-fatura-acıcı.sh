#!/bin/bash

# Yeni 16-02-26 / 16.53 - Browser Fix Installer

# 1. ADIM: Kaynak dosya kontrolü
# Scriptin çalıştığı dizinde 'mozilla' dosyası var mı bakıyoruz.
if [ ! -f "mozilla" ]; then
    echo "HATA: Bulunduğunuz dizinde 'mozilla' isimli dosya bulunamadı!"
    echo "Lütfen önce filtreleme kodlarını içeren 'mozilla' dosyasını oluşturun."
    exit 1
fi

echo "İşlem başlatılıyor..."

# 2. ADIM: Eski dosya veya link varsa temizle (Çakışmayı önlemek için)
if [ -e "/usr/bin/mozilla" ] || [ -L "/usr/bin/mozilla" ]; then
    echo "Mevcut /usr/bin/mozilla ismi değiştiriliyor..."
    sudo mv /usr/bin/mozilla /usr/bin/mozilla_old
fi

# 3. ADIM: Dosyayı kopyala
echo "'mozilla' dosyası /usr/bin/ altına kopyalanıyor..."
sudo cp mozilla /usr/bin/mozilla

# 4. ADIM: Çalıştırma izni ver
echo "Çalıştırma izni veriliyor (+x)..."
sudo chmod +x /usr/bin/mozilla

# 5. ADIM: Kontrol ve Onay
if [ -x "/usr/bin/mozilla" ]; then
    echo "------------------------------------------------"
    echo "BAŞARILI: İşlem tamamlandı."
    echo "Dosya Yolu: /usr/bin/mozilla"
    echo "İzinler:"
    ls -l /usr/bin/mozilla
    echo "------------------------------------------------"
else
    echo "HATA: Dosya kopyalandı ama çalıştırma izni verilemedi!"
    exit 1
fi

# Yeni 16-02-26 / 16.53