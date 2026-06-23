@echo off
:: ═══════════════════════════════════════════════════════════════
::  J.A.R.V.I.S. v5.0 — Instalador automático de dependencias
::  Ejecuta: instalar.bat
:: ═══════════════════════════════════════════════════════════════
echo.
echo  ╔═══════════════════════════════════════════════════════╗
echo  ║   J.A.R.V.I.S. v5.0 - Instalador de dependencias    ║
echo  ╚═══════════════════════════════════════════════════════╝
echo.

python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo  [ERROR] Python no encontrado. Instala Python 3.10+ desde python.org
    pause
    exit /b 1
)

echo  [1/6] Actualizando pip...
python -m pip install --upgrade pip --quiet

echo  [2/6] Instalando SpeechRecognition...
pip install SpeechRecognition --quiet

echo  [3/6] Instalando pyttsx3 (voz)...
pip install pyttsx3 --quiet

echo  [4/6] Instalando PyAudio...
pip install pyaudio --quiet
if %errorlevel% neq 0 (
    echo  [!] PyAudio falló. Intentando sounddevice como alternativa...
    pip install sounddevice numpy --quiet
)

echo  [5/6] Instalando psutil, requests, feedparser, pygame...
pip install psutil requests feedparser pygame --quiet

echo  [6/6] Instalando cliente Ollama...
pip install ollama --quiet

echo.
echo  ═══════════════════════════════════════════════════════
echo  ✓ Instalación completada.
echo.
echo  PARA IA LOCAL (opcional pero recomendado):
echo    1. Descarga Ollama desde: https://ollama.com
echo    2. Instálalo y ejecuta en terminal: ollama pull llama3
echo    3. Luego: ollama serve
echo.
echo  PARA INICIAR JARVIS:
echo    python jarvis.py
echo  ═══════════════════════════════════════════════════════
echo.
pause
