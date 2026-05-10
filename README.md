# 🔇 NoEnvironmentAudio-JR

<p align="center">
  <img src="https://img.shields.io/badge/FiveM-Resource-blue?style=for-the-badge&logo=cloudflare" />
  <img src="https://img.shields.io/badge/GTA%20V-Compatible-green?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Side-Client--Only-orange?style=for-the-badge" />
  <img src="https://img.shields.io/badge/License-MIT-lightgrey?style=for-the-badge" />
</p>

---

> 🇪🇸 **Español** | 🇬🇧 [English below](#-noenvironmentaudio-jr--english)

---

## 🇪🇸 NoEnvironmentAudio-JR — Español

Script para **FiveM / GTA V** que elimina los sonidos ambientales de NPCs, música de interiores (tiendas, Ammu-Nation, oficinas), sirenas de coches de policía lejanos y música de búsqueda, para conseguir una experiencia de audio limpia en tu servidor.

---

### ✨ Características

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

### 📁 Estructura

```
NoEnvironmentAudio-JR/
├── fxmanifest.lua
└── client.lua
```

---

### 🚀 Instalación

1. Descarga o clona este repositorio.
2. Coloca la carpeta en el directorio `resources` de tu servidor FiveM.
3. Añade la siguiente línea a tu `server.cfg`:

```cfg
ensure NoEnvironmentAudio-JR
```

4. Reinicia el servidor.

---

### ⚙️ Compatibilidad

| Campo | Valor |
|---|---|
| **Framework** | Vanilla FiveM (sin dependencias) |
| **Juego** | GTA V |
| **Lado** | Client-side únicamente |
| **fx_version** | `cerulean` |

---

### 🛠️ Cómo funciona

El script ejecuta un bucle en el cliente cada **1000 ms** que realiza las siguientes acciones:

- **Activa audio scenes** de bloqueo global (`FBI_HEIST_H5_MUTE_AMBIENCE_SCENE`, etc.) que anulan la música ambiental del juego.
- **Detiene audio scenes** de interiores específicos (tiendas, Ammu-Nation, oficinas, casas de los personajes, garajes de lujo, etc.).
- **Itera sobre todos los peds** del pool del juego y silencia su speech ambiental y sonidos de dolor.
- **Itera sobre todos los vehículos** del pool y apaga la radio y mutea las sirenas de aquellos conducidos por NPCs.
- **Aplica audio flags** globales para deshabilitar música de policía, vuelo y búsqueda.

---

### 📝 Notas

- Este script **no afecta al jugador local**: la radio del propio vehículo del jugador no se ve alterada.
- El bucle de `1000 ms` es suficientemente ligero para no impactar el rendimiento del cliente.
- Si quieres conservar la música de algún interior específico, elimina su entrada de la tabla `interiorScenes` en `client.lua`.

---
---

## 🇬🇧 NoEnvironmentAudio-JR — English

A **FiveM / GTA V** resource that removes ambient NPC sounds, interior music (stores, Ammu-Nation, offices), distant police car sirens, and wanted-level music — giving your server a clean, immersive audio experience.

---

### ✨ Features

| Feature | Description |
|---|---|
| 🚔 Distant sirens | Disables distant police car sirens |
| 🎵 Interior music | Suppresses music in stores, Ammu-Nation, offices and garages |
| 📻 NPC radio | Turns off the radio in all NPC-driven vehicles |
| 🔕 NPC sirens | Mutes sirens on vehicles driven by NPCs |
| 🗣️ NPC voices | Stops ambient speech and pain sounds from peds |
| 🎼 Wanted music | Disables music when the player has wanted stars |
| ✈️ Flight music | Removes ambient music while piloting aircraft |

---

### 📁 Structure

```
NoEnvironmentAudio-JR/
├── fxmanifest.lua
└── client.lua
```

---

### 🚀 Installation

1. Download or clone this repository.
2. Place the folder inside your FiveM server's `resources` directory.
3. Add the following line to your `server.cfg`:

```cfg
ensure NoEnvironmentAudio-JR
```

4. Restart the server.

---

### ⚙️ Compatibility

| Field | Value |
|---|---|
| **Framework** | Vanilla FiveM (no dependencies) |
| **Game** | GTA V |
| **Side** | Client-side only |
| **fx_version** | `cerulean` |

---

### 🛠️ How it works

The script runs a client-side loop every **1000 ms** that performs the following actions:

- **Activates global audio blocking scenes** (`FBI_HEIST_H5_MUTE_AMBIENCE_SCENE`, etc.) that override the game's ambient music system.
- **Stops interior-specific audio scenes** (shops, Ammu-Nation, offices, character houses, luxury garages, etc.).
- **Iterates over all peds** in the game pool and silences their ambient speech and pain audio.
- **Iterates over all vehicles** in the game pool, turning off the radio and muting sirens on those driven by NPCs.
- **Applies global audio flags** to disable police, flight and wanted-level music.

---

### 📝 Notes

- This script **does not affect the local player**: the player's own vehicle radio remains untouched.
- The `1000 ms` loop is lightweight and has no noticeable impact on client performance.
- If you want to keep music in a specific interior, simply remove its entry from the `interiorScenes` table in `client.lua`.

---

## 📄 License / Licencia

This project is licensed under the **MIT License** — you are free to use, modify, and distribute it.  
Este proyecto se distribuye bajo la licencia **MIT** — puedes usarlo, modificarlo y redistribuirlo libremente.

---

## 🤝 Contributing / Contribuciones

Pull requests are welcome. For major changes, please open an issue first to discuss what you would like to change.  
Los pull requests son bienvenidos. Para cambios importantes, abre primero un issue explicando qué te gustaría modificar.
