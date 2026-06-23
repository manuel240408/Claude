"""
╔══════════════════════════════════════════════════════════════════════════════╗
║  J.A.R.V.I.S.  ·  Just A Rather Very Intelligent System  ·  v5.0             ║
║  Asistente de IA personal — Español Mexicano — Interfaz Iron Man             ║
║  Punto de entrada principal                                                  ║
╚══════════════════════════════════════════════════════════════════════════════╝
"""

import sys
import os

# Aseguramos que el directorio del proyecto esté en el path
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from modules.app import JarvisApp
import tkinter as tk


if __name__ == '__main__':
    root = tk.Tk()
    try:
        root.iconbitmap(default='')
    except Exception:
        pass
    app = JarvisApp(root)
    root.mainloop()
