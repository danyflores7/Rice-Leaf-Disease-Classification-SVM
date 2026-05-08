# Rice Leaf Disease Classification 🌾🔬

Este proyecto presenta un **pipeline automatizado de aprendizaje automático (Machine Learning)** para la clasificación de enfermedades en hojas de arroz. Utiliza una arquitectura híbrida que combina el poder de extracción de características de aprendizaje profundo (Deep Learning) con la robustez estadística de los modelos clásicos de clasificación.

## 🧠 Arquitectura del Modelo
El modelo utiliza un enfoque híbrido de dos fases:
1. **Extracción de Características (Feature Extraction):** Utiliza **MobileNetV2** (preentrenado en ImageNet) para analizar las imágenes y extraer representaciones visuales de alto nivel (vectores de características).
2. **Clasificación:** Emplea una **Máquina de Vectores de Soporte (SVM)**, optimizada mediante *GridSearch*, para clasificar las características extraídas y diagnosticar la enfermedad específica de la hoja.

## ✨ Características del Pipeline
- **Descarga automatizada del dataset:** Se integra con fuentes de datos (formato YOLO) programáticamente.
- **Preprocesamiento y Aumento de Datos:** Recorte inteligente de las hojas (`dataset_balanced_crops`) y técnicas de *Data Augmentation* para combatir el desbalance de clases.
- **Optimización de hiperparámetros:** Uso de `GridSearchCV` para encontrar los mejores parámetros del modelo SVM.
- **Evaluación Estadística:** Generación de métricas de precisión, recall, f1-score y una **Matriz de Confusión** visual para evaluar el desempeño.

## 📂 Estructura del Proyecto

- `Rice_Leaf_Disease_Classification.ipynb`: El cuaderno de Jupyter principal que contiene todo el código, desde la descarga del dataset hasta la evaluación del modelo.
- `requirements.txt`: Dependencias universales del proyecto.
- `install_env.sh`: Script de instalación optimizado específicamente para usuarios de macOS con procesadores Apple Silicon (M1/M2/M3).
- `confusion_matrix.png`: Gráfico generado por el modelo mostrando la tasa de aciertos y confusiones por clase.

> **Nota sobre los datos:** Los archivos masivos como `X.npy`, `y.npy` y las carpetas de imágenes no se incluyen en este repositorio. El script descargará y generará estos archivos automáticamente al ejecutar el código.

## 🚀 Cómo reproducir el experimento

### Prerrequisitos
Debes tener instalado Python 3.8 o superior. Se recomienda encarecidamente utilizar un entorno virtual.

### Instalación General (Windows, Linux, macOS Intel)
1. Clona este repositorio:
   ```bash
   git clone https://github.com/TU_USUARIO/Rice_Leaf_Disease_Classification.git
   cd Rice_Leaf_Disease_Classification
   ```
2. Crea y activa un entorno virtual:
   ```bash
   python3 -m venv venv
   source venv/bin/activate  # En Windows usa: venv\Scripts\activate
   ```
3. Instala las dependencias:
   ```bash
   pip install -r requirements.txt
   ```

### Instalación Optimizada (Apple Silicon M1/M2/M3)
Si usas una Mac moderna, puedes usar el script incluido para instalar versiones de TensorFlow aceleradas por hardware:
```bash
python3 -m venv venv
source venv/bin/activate
chmod +x install_env.sh
./install_env.sh
```

### Ejecución
1. Inicia Jupyter Lab:
   ```bash
   jupyter lab
   ```
2. Abre el archivo `Rice_Leaf_Disease_Classification.ipynb`.
3. Ejecuta todas las celdas secuencialmente. El notebook se encargará de descargar las imágenes, procesarlas, entrenar el modelo y generar las gráficas de resultados.

## 📊 Resultados
Los resultados del entrenamiento se muestran al final del cuaderno, incluyendo la precisión global y una matriz de confusión detallada (`confusion_matrix.png`) que permite observar la capacidad del modelo para distinguir entre diferentes enfermedades del arroz (como Tizón bacteriano, Mancha parda, etc.).

## 📝 Licencia
Este proyecto se distribuye bajo la licencia MIT. Siéntete libre de utilizarlo y modificarlo para tus propias investigaciones.
