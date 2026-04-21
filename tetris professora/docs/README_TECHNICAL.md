# 📚 DOCUMENTACIÓN TÉCNICA - TETRIS PROFESSORA

## 🏗️ **ARQUITECTURA DETALLADA**

### 📦 **Patrón de Capas**

```
┌─────────────────┐
│   PRESENTACIÓN  │ ← ui/ (Swing Components)
├─────────────────┤
│     DOMINIO     │ ← domain/ (Lógica de Negocio)  
├─────────────────┤
│    SERVICIOS    │ ← engine/ + events/ (Coordinación)
├─────────────────┤
│   PERSISTENCIA  │ ← io/ (Datos)
└─────────────────┘
```

### 🔄 **Flujo de Datos**

```mermaid
graph TD
    A[InputHandler] --> B[Partida]
    B --> C[Tabuleiro]
    B --> D[Tetromino]
    B --> E[SistemaPontuacao]
    
    F[GameEngine] --> B
    B --> G[PublicadorEventos]
    
    H[TelaPrincipal] --> I[GamePanel]
    H --> J[ScorePanel]
    J --> K[MusicPlayer]
```

## 🎮 **CLASES PRINCIPALES**

### 🎯 **Domain Layer**

#### **`Partida.java`** - Coordinador Principal
```java
- Estado del juego (puntuación, nivel, gameOver)
- Gestión de tetrominós (actual, próximo)
- Procesamiento de caídas y fijaciones
- Cálculo de puntos y niveles
- Publicación de eventos
```

#### **`Tabuleiro.java`** - Tablero de Juego
```java
- Matriz 10x20 para representar el campo
- Validación de posiciones
- Fijación de piezas
- Eliminación de líneas completas
- Detección de colisiones
```

#### **`Tetromino.java`** - Piezas del Juego
```java
- 7 tipos clásicos (I, O, T, S, Z, J, L)
- Sistema de rotación (4 estados)
- Movimiento en coordenadas X,Y
- Matrices de forma por rotación
```

#### **`SistemaPontuacao.java`** - Mecánicas de Progresión
```java
- Cálculo de puntos por líneas eliminadas
- Progresión de niveles (cada 10 líneas)
- Cálculo de velocidad por nivel
- Multiplicadores de puntuación
```

### ⚙️ **Engine Layer**

#### **`GameEngine.java`** - Motor Principal
```java
- Ciclo principal del juego (run loop)
- Gestión de estado (rodando/parado)
- Coordinación con ThreadLoop
- Manejo de Game Over
```

#### **`ThreadLoop.java`** - Bucle de Actualización
```java
- Thread separado para el game loop
- Control de velocidad (delay configurable)
- Manejo de interrupciones
- Ejecución de tareas repetitivas
```

### 🎨 **UI Layer**

#### **`TelaPrincipal.java`** - Ventana Principal
```java
- CardLayout para menú/juego
- Coordinación de componentes
- Gestión de eventos de input
- Auto-dimensionamiento de ventana
```

#### **`GamePanel.java`** - Área de Juego
```java
- Renderizado del tablero
- Visualización de piezas
- Gestión de colores y estilos
- Actualización en tiempo real
```

#### **`ScorePanel.java`** - Panel de Información
```java
- Estadísticas del juego
- Controles de música integrados
- Información del track actual
- Layout adaptativo
```

#### **`MusicPlayer.java`** - Reproductor de Audio
```java
- Java Sound API
- Gestión de playlist
- Estados de reproducción
- Navegación de tracks
```

## 🎵 **INTEGRACIÓN DE AUDIO**

### 🔧 **Arquitectura del Reproductor**

```java
MusicPlayer {
    - List<File> playlist
    - Clip currentClip
    - Estados: isPlaying, isPaused
    - Métodos: play(), pause(), nextTrack(), previousTrack()
}
```

### 📂 **Gestión de Archivos**
1. **Escaneo automático** de carpeta `music/` al inicializar
2. **Filtrado por extensión** (.wav, .au, .aiff)
3. **Carga lazy** de archivos (solo al reproducir)
4. **Manejo de errores** para archivos corruptos

### 🎛️ **Estados de Reproducción**
```java
STOPPED  → [play()]     → PLAYING
PLAYING  → [pause()]    → PAUSED
PAUSED   → [play()]     → PLAYING
PLAYING  → [nextTrack()] → PLAYING (nueva canción)
```

## 🎨 **SISTEMA DE THEMING**

### 🟢 **Paleta de Colores Verde**
```java
// Colores base
VERDE_OSCURO     = Color(0, 100, 0)     // Fondo principal
VERDE_CLARO      = Color(144, 238, 144)  // Highlights
VERDE_LIMA       = Color(50, 205, 50)    // Acentos
VERDE_BOSQUE     = Color(34, 139, 34)    // Bordes

// Colores de juego
FONDO_TABLERO    = Color(0, 50, 0)       // Fondo más oscuro
LINEAS_GRID      = Color(34, 139, 34)    // Lines sutiles
```

### 🎨 **Colores de Piezas Mejorados**
```java
// Función brightenColor() para mejor visibilidad
private Color brightenColor(Color original) {
    int r = Math.min(255, (int)(original.getRed() * 1.3));
    int g = Math.min(255, (int)(original.getGreen() * 1.3));
    int b = Math.min(255, (int)(original.getBlue() * 1.3));
    return new Color(r, g, b);
}
```

## 💾 **PERSISTENCIA DE DATOS**

### 🏆 **ScoreRepository - Highscores**
```java
// Estructura JSON
{
    "bestScore": 15000,
    "playerName": "ANDRES",
    "level": 5,
    "date": "2025-11-13"
}
```

### 💿 **SaveManager - Partidas**
```java
// Serialización Java nativa
ObjectOutputStream → partida_salva.dat
- Estado completo de Partida
- Recuperación automática
- Manejo de excepciones
```

## ⚡ **OPTIMIZACIONES**

### 🔄 **Gestión de Threads**
- **Thread principal UI**: Swing Event Dispatch Thread
- **Thread del juego**: ThreadLoop independiente
- **Sincronización**: Comunicación thread-safe via SwingUtilities.invokeLater()

### 🎨 **Renderizado Eficiente**
- **Repaint selectivo**: Solo cuando hay cambios
- **Buffering**: Uso de double-buffering automático de Swing
- **Colores cached**: Instancias de Color reutilizadas

### 💾 **Memoria**
- **Lazy loading**: Audio cargado solo cuando se reproduce
- **Reutilización de objetos**: Tetrominós copiados en lugar de crear nuevos
- **Garbage collection friendly**: Referencias nulas al limpiar

## 🧪 **TESTING STRATEGY**

### 🎯 **Cobertura por Capa**
```
📊 Domain Layer     → 90% cubierto (lógica crítica)
⚙️  Engine Layer     → 70% cubierto (integración)
🎨 UI Layer         → 30% cubierto (testing manual)
💾 Persistence      → 80% cubierto (casos críticos)
```

### 🔧 **Tipos de Tests**
- **Unit Tests**: Lógica aislada de dominio
- **Integration Tests**: Interacción entre componentes
- **Manual Tests**: UI y experiencia de usuario

## 🚀 **EXTENSIBILIDAD**

### 🎨 **Añadir Nuevos Temas**
```java
// Crear nueva clase ThemeManager
public class ThemeManager {
    private ColorScheme currentScheme;
    public void applyTheme(String themeName);
}
```

### 🎵 **Soporte para Más Formatos de Audio**
```java
// Extender AudioFileFilter
private boolean isAudioFile(String filename) {
    return filename.matches(".*\\.(wav|au|aiff|mp3|ogg)$");
}
```

### 🎮 **Nuevos Modos de Juego**
```java
// Implementar interface GameMode
public interface GameMode {
    void setupGame(Partida partida);
    boolean shouldLevelUp(int totalLinhas);
    int calculateScore(int lines, int level);
}
```

---

**🏗️ Esta documentación técnica proporciona la base para entender y extender el proyecto Tetris Professora.**