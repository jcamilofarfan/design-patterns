# Patrón Singleton (Autoload) en Godot

Guía práctica del módulo **singleton** para la serie de patrones de diseño en Godot. Aquí verás cómo centralizar servicios y configuración global usando autoloads.

## 🎯 Objetivo
- Exponer servicios globales sin instanciar manualmente.
- Mantener estado compartido (audio, guardado, configuración) durante todo el juego.
- Mostrar interacción desde la escena principal y una escena de jefe.

## 🗂️ Archivos Clave
- [singleton/scenes/main.tscn](scenes/main.tscn) — UI principal para probar servicios.
- [singleton/scenes/boss_fight.tscn](scenes/boss_fight.tscn) — Escena de jefe que consume los servicios.
- [singleton/scripts/main.gd](scripts/main.gd) — Lógica de botones y navegación.
- [singleton/scripts/boss_fight.gd](scripts/boss_fight.gd) — Flujo de la pelea.
- [singleton/scripts/services/audio_service.gd](scripts/services/audio_service.gd) — Servicio global de audio.
- [singleton/scripts/services/save_service.gd](scripts/services/save_service.gd) — Servicio global de guardado.
- [singleton/scripts/patterns/game_config.gd](scripts/patterns/game_config.gd) — Configuración global.
- [singleton/scripts/patterns/boss_fight_director.gd](scripts/patterns/boss_fight_director.gd) — Director de fases del jefe.

## ⚙️ Cómo funciona el autoload
- El proyecto declara `AudioService` como autoload en `project.godot`, disponible en todo el árbol de nodos.
- `SaveService` y `GameConfig` se instancian manualmente cuando se necesitan (dentro de la UI principal), manteniendo el mismo patrón de acceso global.
- Los scripts acceden a los servicios directamente (p. ej. `AudioService.play_ui_click()`).

## ▶️ Probar la demo
1) Abrir el proyecto con Godot 4.5 o superior.  
2) Cargar [singleton/scenes/main.tscn](scenes/main.tscn).  
3) Ejecutar **Play**.

### Controles en la UI principal
- **Play Click**: imprime un mensaje en consola simulando un SFX.
- **Next Boss Phase**: avanza la fase usando `BossFightDirector` (si estás en la escena de jefe).
- **Save Root Service**: crea y usa `SaveService` para simular un guardado.
- **Show/Reset Config**: consulta o reinicia valores de `GameConfig`.
- **Go Boss Fight**: cambia a la escena de jefe para ver los servicios en acción.

## 🧩 Diagrama rápido de responsabilidades
- **AudioService**: capa única para SFX/música (autoload).
- **SaveService**: operaciones de guardado (instancia manual hacia root).
- **GameConfig**: almacén de configuración; interfaz `get_value`/`set_value`(se pierde al cerrar).
- **BossFightDirector**: orquesta fases de la pelea; muestra coordinación con servicios.
- **Scenes (main/boss)**: front-end interactivo para ejercitar el patrón.

## ✅ Checklist de conceptos cubiertos
- Autoload de Godot para instancias únicas.
- Acceso global a servicios desde cualquier escena.
- Estado persistente durante la sesión de juego.
- Separación entre interfaz (escenas) y lógica (servicios/patrones).

## 🔗 Recursos
- Documentación oficial: https://docs.godotengine.org/en/stable/tutorials/scripting/singletons_autoload.html

---
Hecho para la serie de patrones de diseño en Godot. 🎮
