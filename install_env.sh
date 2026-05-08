#!/bin/bash
source venv/bin/activate
pip install --upgrade pip
echo "Instalando paquetes optimizados para Apple Silicon (M1)..."
pip install tensorflow-macos tensorflow-metal scikit-learn jupyterlab opencv-python kagglehub numpy matplotlib
echo "Instalación completada exitosamente."
