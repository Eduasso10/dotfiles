# dotfiles

Esencia visual y de funcionamiento de CachyOS + COSMIC (portátil "prestige", MSI Prestige 15 A11SCX), para reproducir el mismo aspecto, los mismos atajos y la config de terminal/shell en otra máquina CachyOS. No incluye la lista de paquetes instalados: eso se reinstala aparte según lo que necesites en cada máquina.

## Qué hay aquí

Cada carpeta de primer nivel es un "paquete" de [GNU Stow](https://www.gnu.org/software/stow/): su contenido espeja la ruta destino relativa a `$HOME`.

| Paquete | Contenido |
|---|---|
| `shell` | zsh, bash, fish (`config.fish` delega en `cachyos-*-config`) — el funcionamiento base del shell |
| `alacritty` | config del terminal |
| `theming` | qt5ct/qt6ct + tema custom COSMIC (`themes/customtheme.ron`) |
| `cosmic` | atajos de teclado, layout de panel/dock, apps ancladas, applets (audio/batería/hora), tema claro/oscuro, ajustes de CosmicTk, comportamiento de ventanas/tiling y espacios de trabajo, distribución de teclado |

## Qué se dejó fuera a propósito

- **Paquetes instalados**: no se versiona ninguna lista de paquetes (pacman/AUR). No importa qué apps tengas instaladas, solo el aspecto y el comportamiento del sistema.
- **Configs de herramientas sueltas** (editor micro, btop, VS Code, Claude Code, `.gitconfig`, `mimeapps.list`): no son parte de la esencia visual/atajos/terminal del sistema, así que no se versionan aquí.
- **Credenciales/secretos**: `~/.ssh`, `~/.gnupg`, tokens de herramientas de IA/Docker, storage de navegadores.
- **Específico de esta máquina**: dentro de `CosmicComp` se dejaron fuera `input_default` (velocidad del touchpad ajustada a mano para este trackpad concreto) y `pinned_workspaces` (contiene el EDID del panel interno de este portátil). El resto de `CosmicComp` (tiling, autotile, espacios de trabajo, distribución de teclado, snap de bordes, focus-follows-cursor...) sí se versiona porque no depende del hardware. También fuera: `com.system76.CosmicBackground` (ruta absoluta a un wallpaper personal), `gtk-3.0`/`gtk-4.0`/`kdeglobals` (regenerados automáticamente por COSMIC a partir del tema de arriba), `user-dirs.dirs` (nombres de carpeta localizados).

Si en el futuro quieres reproducir también el fondo de pantalla, copia la imagen dentro del repo y añade el paso a mano en este README.

## Nota sobre `qt5ct`/`qt6ct`

Esos ficheros necesitan una ruta absoluta al color scheme (el formato no admite rutas relativas a `$HOME`). El repo guarda un placeholder `__DOTFILES_HOME__` en vez de tu usuario actual; `install.sh --apply` lo resuelve al `$HOME` real de la máquina donde lo ejecutes, así que funciona con cualquier nombre de usuario.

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

Después de aplicar, pasos manuales que este repo no automatiza:
- Ajustes de pantalla/touchpad específicos del hardware (COSMIC Settings > Displays / Touchpad).
- Fondo de pantalla (COSMIC Settings > Wallpaper).
