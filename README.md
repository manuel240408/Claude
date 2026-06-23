# J.A.R.V.I.S. v5.0 — Guía completa de instalación y uso

## Estructura del proyecto

```
JARVIS/
│
├── jarvis.py           ← ARCHIVO PRINCIPAL (ejecuta este)
├── requirements.txt    ← Lista de dependencias pip
├── instalar.bat        ← Instalador automático (solo Windows)
├── JARVIS.bat          ← Lanzador con doble clic
│
├── modules/
│   ├── __init__.py
│   ├── app.py          ← Interfaz gráfica completa
│   ├── hud.py          ← Animación HUD Iron Man
│   ├── commands.py     ← Procesador de comandos (cerebro)
│   ├── voice.py        ← Motor de voz TTS + STT
│   ├── system.py       ← Control del sistema, apps, volumen
│   ├── music.py        ← Reproducción YouTube / local
│   ├── tasks.py        ← Tareas, notas, alarmas
│   ├── info.py         ← Clima y noticias en tiempo real
│   ├── ai.py           ← IA local con Ollama
│   └── theme.py        ← Colores de la interfaz
│
└── data/               ← Se crea automáticamente
    ├── tasks.json
    ├── notes.json
    └── alarms.json
```

---

## PASOS PARA EJECUTAR JARVIS

### Paso 1 — Instalar Python
- Descarga Python 3.10 o superior desde: https://python.org/downloads
- Durante la instalación marca la casilla **"Add Python to PATH"**

### Paso 2 — Instalar dependencias
Opción A (recomendada): Doble clic en `instalar.bat`

Opción B (manual, abre CMD en la carpeta JARVIS):
```
pip install pyttsx3 SpeechRecognition pyaudio psutil feedparser pygame requests ollama
```

Si PyAudio falla en Windows:
```
pip install sounddevice numpy
```

### Paso 3 — (Opcional) Instalar Ollama para IA local
1. Descarga desde: https://ollama.com
2. Instala y ejecuta en terminal:
   ```
   ollama pull llama3
   ollama serve
   ```
   Con esto JARVIS tendrá IA conversacional local completa.
   Sin Ollama funciona todo excepto conversación avanzada por IA.

### Paso 4 — Abrir en VS Code
1. Abre VS Code
2. Archivo → Abrir carpeta → selecciona la carpeta `JARVIS`
3. Abre `jarvis.py`
4. Presiona `F5` o el botón ▶ Run

O desde terminal:
```
python jarvis.py
```

O doble clic en `JARVIS.bat`

---

## COMANDOS DE VOZ / TEXTO

### Control del sistema
| Lo que dices | Qué hace |
|---|---|
| "dime la hora" | Hora actual |
| "qué fecha es hoy" | Fecha completa |
| "uso del sistema" | CPU, RAM y disco |
| "batería" | Estado de batería |
| "captura de pantalla" | Guarda PNG en el escritorio |
| "sube el brillo" | Brillo al 100% |
| "baja el brillo" | Brillo al 30% |
| "bloquea la pantalla" | Bloqueo de sesión |
| "apaga el pc" | Apagado en 10 segundos |
| "reinicia el pc" | Reinicio en 5 segundos |

### Aplicaciones
| Lo que dices | Qué hace |
|---|---|
| "abre chrome" | Abre Google Chrome |
| "abre spotify" | Abre Spotify |
| "abre word" | Abre Microsoft Word |
| "abre la calculadora" | Abre calculadora |
| "cierra chrome" | Cierra Chrome |
| "abre youtube" | Abre YouTube en el navegador |
| "abre netflix" | Abre Netflix |
| "abre chatgpt" | Abre ChatGPT |

### Música
| Lo que dices | Qué hace |
|---|---|
| "pon Bad Bunny en youtube" | Busca en YouTube |
| "reproduce Kendrick Lamar en spotify" | Busca en Spotify |
| "música para trabajar" | Música en YouTube |
| "pausa la música" | Pausa/reanuda |
| "siguiente canción" | Siguiente pista |
| "canción anterior" | Pista anterior |
| "sube el volumen" | Sube volumen del sistema |
| "baja el volumen" | Baja volumen del sistema |
| "silencio" | Mute |

### Información en tiempo real
| Lo que dices | Qué hace |
|---|---|
| "clima en Monterrey" | Temperatura y condiciones |
| "clima en Madrid" | Clima de cualquier ciudad |
| "últimas noticias" | Noticias de México |
| "noticias de tecnología" | Noticias por tema |
| "busca inteligencia artificial" | Busca en Google |
| "busca en youtube tutoriales python" | Busca en YouTube |

### Tareas y notas
| Lo que dices | Qué hace |
|---|---|
| "agrega tarea revisar el correo" | Crea una tarea |
| "mis tareas" | Lista tareas pendientes |
| "tarea completada 1" | Marca tarea 1 como hecha |
| "guarda nota reunión a las 3" | Guarda una nota |
| "mis notas" | Ve las últimas notas |
| "pon alarma a las 8:00" | Crea una alarma |
| "mis alarmas" | Lista alarmas activas |

### IA conversacional (requiere Ollama)
| Lo que dices | Qué hace |
|---|---|
| "explícame qué es machine learning" | Responde con IA local |
| "¿qué piensas sobre el universo?" | Conversación natural |
| Cualquier pregunta larga | Activa la IA |
| "nueva conversación" | Limpia historial de IA |

### Utilidades
| Lo que dices | Qué hace |
|---|---|
| "cuánto es 347 más 819" | Calculadora básica |
| "ponme un timer de 5 minutos" | Temporizador |
| "busca en wikipedia Python" | Abre Wikipedia |
| "cuéntame un chiste" | Chiste de tecnología |
| "ayuda" | Lista de comandos |
| "adiós" | Cierra JARVIS |

---

## PERSONALIZACIÓN

### Cambiar ciudad por defecto del clima
En `modules/commands.py`, función `_extract_city()`:
```python
ciudad = "Ciudad de México"   # ← cambia aquí
```

### Cambiar modelo de IA
En `modules/ai.py`:
```python
OLLAMA_MODEL = "llama3"   # ← cambia a "mistral", "phi3", "gemma", etc.
```

### Cambiar personalidad de la IA
En `modules/ai.py`, variable `SYSTEM_PROMPT`.

### Agregar aplicaciones personalizadas
En `modules/system.py`, diccionario `APP_ALIASES`:
```python
'miaplicacion': ['mi app', 'abrir mi app'],
```

### Agregar sitios web
En `modules/system.py`, diccionario `WEB_ALIASES`:
```python
'MiSitio': (['mi sitio', 'sitio web'], 'https://misitio.com'),
```

---

## SOLUCIÓN DE PROBLEMAS

**No hay voz:** Instala `pip install pyttsx3`
**No reconoce voz:** Instala `pip install pyaudio` o `pip install sounddevice numpy`
**IA no responde:** Ejecuta `ollama serve` en otra terminal
**Error de red en clima/noticias:** Verifica tu conexión a Internet
**PyAudio no instala:** Descarga el wheel desde https://www.lfd.uci.edu/~gohlke/pythonlibs/#pyaudio y usa `pip install archivo.whl`
