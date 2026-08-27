# dotfiles

Dotfiles para CachyOS + COSMIC.

## Qué hay aquí

Cada carpeta de primer nivel es un "paquete" de [GNU Stow](https://www.gnu.org/software/stow/): su contenido espeja la ruta destino relativa a `$HOME`.

| Paquete | Contenido |
|---|---|
| `shell` | zsh, bash, fish (`config.fish` delega en `cachyos-*-config`) — el funcionamiento base del shell |
| `alacritty` | config del terminal |
| `theming` | qt5ct/qt6ct + tema custom COSMIC (`themes/customtheme.ron`) |
| `cosmic` | atajos de teclado, layout de panel/dock, apps ancladas, applets (audio/batería/hora), tema claro/oscuro, ajustes de CosmicTk, comportamiento de ventanas/tiling y espacios de trabajo, distribución de teclado |

## Uso en una máquina nueva

```sh
git clone <url-de-este-repo> ~/dotfiles
cd ~/dotfiles

# 1. dry-run de los symlinks (no toca nada)
./install.sh

# 2. si el dry-run tiene buena pinta, aplica los symlinks
./install.sh --apply
```

Requiere `stow` (`sudo pacman -S stow`).
