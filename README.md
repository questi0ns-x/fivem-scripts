# 🔇 FiveM — NPC Audio Blocker

> Script para **FiveM / GTA V** que elimina los sonidos ambientales de NPCs, música de interiores (tiendas, Ammu-Nation, oficinas), sirenas de coches de policía lejanos y música de búsqueda, para conseguir una experiencia de audio limpia en tu servidor.

---

## ✨ Características

| Función | Descripción |
|---|---|
| 🚔 Sirenas lejanas | Desactiva los coches de policía lejanos con sirenas |
| 🎵 Música de interiores | Suprime la música de tiendas, Ammu-Nation, oficinas y garajes |
| 📻 Radio de NPCs | Apaga la radio de todos los vehículos de NPCs |
| 🔕 Sirenas de NPCs | Mutea las sirenas de vehículos conducidos por NPCs |
| 🗣️ Voz de NPCs | Detiene el speech ambiental y gritos de dolor de los peds |
| 🎼 Música de búsqueda | Desactiva la música al tener estrellas de búsqueda |
| ✈️ Música de vuelo | Elimina la música ambiental al pilotar aeronaves |

---

## 📁 Estructura

```
fivem-npc-audio-blocker/
├── fxmanifest.lua
└── client.lua
```

---

## 🚀 Instalación

1. Descarga o clona este repositorio.
2. Coloca la carpeta en el directorio `resources` de tu servidor FiveM.
3. Añade la siguiente línea a tu `server.cfg`:

```cfg
ensure fivem-npc-audio-blocker
```

4. Reinicia el servidor.

---

## ⚙️ Compatibilidad

| Campo | Valor |
|---|---|
| **Framework** | Vanilla FiveM (sin dependencias) |
| **Juego** | GTA V |
| **Lado** | Client-side únicamente |
| **fx_version** | `cerulean` |

---

## 🛠️ Cómo funciona

El script ejecuta un bucle en el cliente cada **1000 ms** que realiza las siguientes acciones:

- **Activa audio scenes** de bloqueo global (`FBI_HEIST_H5_MUTE_AMBIENCE_SCENE`, etc.) que anulan la música ambiental del juego.
- **Detiene audio scenes** de interiores específicos (tiendas de ropa, Ammu-Nation, oficinas, casas de personajes, etc.).
- **Itera sobre todos los peds** del pool del juego y silencia su speech ambiental y sonidos de dolor.
- **Itera sobre todos los vehículos** del pool y apaga la radio y mutea las sirenas de aquellos conducidos por NPCs.
- **Aplica audio flags** globales para deshabilitar música de policía, vuelo y búsqueda.

---

## 📝 Notas

- Este script **no afecta al jugador local**: la radio del propio vehículo del jugador no se ve alterada.
- El bucle de `1000 ms` es suficientemente ligero para no impactar el rendimiento del cliente.
- Si quieres conservar algún interior específico, basta con eliminar su entrada de la tabla `interiorScenes` en `client.lua`.

---

## 📄 Licencia

Este proyecto se distribuye bajo la licencia **MIT**. Puedes usarlo, modificarlo y distribuirlo libremente.

---

## 🤝 Contribuciones

Los pull requests son bienvenidos. Para cambios importantes, abre primero un issue explicando qué te gustaría modificar.
