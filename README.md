# 🛰️ Satellite Wallpaper Updater

Aggiorna automaticamente lo sfondo del desktop con le ultime immagini della Terra
riprese dai satelliti **GOES-East** e **GOES-West** (NOAA/NESDIS).

---

## ✨ Funzionalità

- 🌍 Scarica immagini in tempo reale dai satelliti GOES-16 e GOES-18
- ⏱️ Aggiornamento automatico configurabile (da 10 minuti a 6 ore)
- 📂 Mantiene solo le N immagini più recenti (risparmio disco)
- 🎨 GUI moderna con tema scuro
- 🖥️ Si avvia con Windows (opzionale)
- ⚙️ Installazione semplice con setup.exe

---

## 📋 Requisiti

- Windows 10 / 11
- Python 3.9+ (solo per compilare dal sorgente)
- Connessione Internet

---

## 🚀 Installazione (Metodo 1 – Installer)

1. Scarica `SatelliteWallpaperUpdater_Setup_v1.0.0.exe`
2. Esegui l'installer e segui la procedura guidata
3. Avvia l'app dal menu Start o dal desktop

---

## 🛠️ Compilare dal sorgente (Metodo 2)

### Requisiti
- Python 3.9+
- Inno Setup 6 (per creare l'installer): https://jrsoftware.org/isdl.php

### Passi

```bat
# 1. Clona/scarica questo progetto
# 2. Apri un terminale nella cartella del progetto

# 3. Esegui lo script di build (installa tutto automaticamente)
build.bat
```

Lo script:
1. Installa PyInstaller via pip
2. Compila `SatelliteWallpaperUpdater.exe` (standalone, nessuna dipendenza)
3. Se trova Inno Setup, crea anche il file `.exe` installer

---

## ⚙️ Uso

| Azione | Come |
|--------|------|
| Avviare l'app | Doppio click sull'exe o dal menu Start |
| Aggiornare subito | Pulsante **"Update Now"** |
| Cambiare satellite | Menu a tendina "Satellite Source" |
| Cambiare intervallo | Menu a tendina "Update Interval" |
| Cambiare cartella | Campo "Images Folder" + Browse |
| Avvio automatico con Windows | Spunta "Run at Windows startup" + Save |
| Avvio minimizzato | Spunta "Start minimized to tray" + Save |

---

## 🌐 Fonti dati

| Fonte | Descrizione |
|-------|-------------|
| GOES-East Color | GOES-16, emisfero est, colori naturali |
| GOES-West Color | GOES-18, emisfero ovest, colori naturali |
| GOES-East Infrared | GOES-16, infrarosso (visibile anche di notte) |
| GOES-West Infrared | GOES-18, infrarosso (visibile anche di notte) |

Dati forniti da **NESDIS / NOAA**: https://www.nesdis.noaa.gov/

---

## 📄 Licenza

MIT License – libero uso, modifica e distribuzione.

Ispirato da: https://github.com/jtholen001/Satellite-Wallpaper-Updater
