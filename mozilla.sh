#!/bin/bash

# Log dosyasının konumu
LOG_FILE="/tmp/jguar_mozilla_debug.log"

# Başlangıç logu ve ham parametreleri kaydet
echo "--- $(date '+%Y-%m-%d %H:%M:%S') ---" >> "$LOG_FILE"
echo "Gelen Ham Parametre: $*" >> "$LOG_FILE"

ARGS="$*"

# Java'nın gönderdiği eski tip -remote openURL(...) parametresini kontrol et
if [[ "$ARGS" == *"-remote"* ]] && [[ "$ARGS" == *"openURL"* ]]; then
    echo "Tespit: Eski tip Java parametresi algılandı." >> "$LOG_FILE"
    
    # Parantez içindeki gerçek dosya yolunu ayıkla
    # Örn: -remote openURL(/tmp/fatura.html) -> /tmp/fatura.html
    CLEAN_URL=$(echo "$ARGS" | sed -e 's/.*openURL(//' -e 's/).*//')
    
    echo "Ayıklanan Temiz Yol: $CLEAN_URL" >> "$LOG_FILE"
    
    # xdg-open ile açmayı dene ve varsa hatayı loga yaz
    xdg-open "$CLEAN_URL" >> "$LOG_FILE" 2>&1
    echo "xdg-open Dönüş Kodu: $?" >> "$LOG_FILE"
else
    echo "Tespit: Normal çağrı yapıldı." >> "$LOG_FILE"
    
    # Olduğu gibi ilet ve hatayı loga yaz
    xdg-open "$@" >> "$LOG_FILE" 2>&1
    echo "xdg-open Dönüş Kodu: $?" >> "$LOG_FILE"
fi

echo "--------------------------------------" >> "$LOG_FILE"
