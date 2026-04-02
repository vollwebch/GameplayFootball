# GameplayFootball

Football game fork based on [GameplayFootball](https://github.com/vi3itor/GameplayFootball) by Bastiaan Konings Schuiling.

## 🎮 Run in GitHub Codespaces (FREE)

### One-click setup:

1. **Fork this repo** (or create a new repo and upload these files)
2. Go to **Code** → **Codespaces** → **Create codespace on main**
3. Wait ~3 minutes for installation and compilation
4. Click the forwarded port **"noVNC"** in the bottom panel
5. Click **Connect** in the noVNC page
6. In the terminal, type:
   ```bash
   cd build && ./gameplayfootball
   ```

### Controls:
| Action | Key |
|--------|-----|
| Move player | Arrow keys |
| Pass | Space |
| Long pass | Shift + Space |
| Shoot | A |
| Sprint | S |
| Sliding tackle | D |
| Switch player | Tab |
| Pause | Escape |

> ⚠️ **Note**: Performance is limited (~15-30 FPS) because it runs on a virtual display without a GPU. Good for testing, not for competitive play!

## 🖥️ Run locally (Linux/Mac/Windows)

See the original [README](https://github.com/vi3itor/GameplayFootball) for full build instructions.

### Quick (Debian/Ubuntu):
```bash
sudo apt-get install git cmake build-essential libgl1-mesa-dev \
  libsdl2-dev libsdl2-image-dev libsdl2-ttf-dev libsdl2-gfx-dev \
  libopenal-dev libboost-all-dev libsqlite3-dev
cd GameplayFootball-codespace
cp -r data/* build
cd build && cmake .. && make -j$(nproc)
./gameplayfootball
```

## License
Apache License 2.0
