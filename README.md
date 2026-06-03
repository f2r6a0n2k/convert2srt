# convert2srt – Dolphin Service Menu für Whisper-Spracherkennung

Rechtsklick auf Audio/Video-Dateien im Dolphin-Dateimanager → automatisch deutsche Untertitel (SRT) erstellen mit OpenAI Whisper.

## Abhängigkeiten

- `ffmpeg` – für Audio-Extraktion
- `python3` + `pip`
- Python-Pakete: `torch`, `openai-whisper`, `srt`

### Python-Pakete installieren

```bash
pip3 install --break-system-packages --no-cache-dir torch --extra-index-url https://download.pytorch.org/whl/cpu
pip3 install --break-system-packages --no-cache-dir openai-whisper srt
```

> **Hinweis:** `--break-system-packages` wird auf Ubuntu/Debian ab Python 3.12 benötigt (PEP 668).  
> `--extra-index-url https://download.pytorch.org/whl/cpu` installiert die CPU-Version von torch (keine CUDA-Abhängigkeiten, deutlich kleiner).

## Installation

```bash
git clone https://github.com/f2r6a0n2k/convert2srt.git
cd convert2srt
chmod +x install.sh
./install.sh
```

Danach `kbuildsycoca5` ausführen oder Dolphin einmal schließen und neu starten.

## Deinstallation

```bash
cd convert2srt
chmod +x uninstall.sh
./uninstall.sh
```

## Nutzung

1. Rechtsklick auf eine Audio- oder Videodatei in Dolphin
2. Menü **In SRT umwandeln** wählen
3. Modell auswählen:
   - **tiny** – schnell, geringe Genauigkeit
   - **base** – empfohlen (gute Balance)
   - **small** – genauer, aber langsamer
   - **medium** – noch genauer
   - **large** – höchste Genauigkeit, sehr langsam auf CPU
4. Ein Konsolenfenster öffnet sich mit Live-Ausgabe
5. Die `.srt`-Datei erscheint im selben Ordner wie die Quelle

## Lizenz

GPL-3.0
