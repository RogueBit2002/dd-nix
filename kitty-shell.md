TODO: come up with some cooler name



Kitty can be started as a background server for other windows *and* panels (wayland layers). 

You know what this mean? **Kitty as good enough performing desktop shell**

## Notes

Start kitty server

`kitty --start-as hidden --override allow_remote_control=socket-only --listen-on unix:<socket>`

--listen-on can expand {kitty_pid} if needed


Start vertical bar

`kitten @ --to unix:<socket> launch --type os-panel --os-panel edge=left --os-panel columns=5 <bar cmd>`

Start launcher

`kitten @ --to unix:<socket> launch --type os-panel --os-panel edge=center-sized --os-panel lines 30 --os-panel columns 30 <launcher>`

lines and columns can be defined in pixels


## How I want my terminal to operate

I want a **floating** kitty window when doing `SUPER + Return`, and a tiled window when running `SUPER + Shift + Return`. 

`SUPER + R` should launch my TUI launcher (most likely `fsel`) in a kitty os-panel. If spawned with `on-demand` keyboard focus, I want the panel to close (possible with python --watcher).

When the launcher runs a normal TUI app (like notetaking, calander, game) it should start a new **floating** kitty window.

When the launcher runs a system TUI app (like impala, bluitui, brightness slider, color-picker) it should **take over** the os-panel

My wm would have the keybind `SUPER + P` to push and pop (AKA float or tile) windows from the scrolling tape, and I want to use the same `SUPER + P` keybind to also "push" this launcher panel back into a normal floating window. From here on it doesn't die due to focus loss anymore, and should behave like a normal window.

Notifications can also be handled by kitty. Small panels can be resized and moved allong the edge of my screen.



Spawning panels is not the hard part, but connecting everything is. I have two options:

- Turn this shell into an actual "package" that I can start multiple times. 
- Treat it as "just" some systemd services that start at graphical-session.target

Both have their benefits, but I'm **currently** leaning towards the second option. It would be nice to have a single packaged solution (like noctalia), but due to the nature of this also requiring window manager configuration I'm not sure this is the best solution. The window manager also has to do complex lookups for the keybinds (`SUPER + P` is *either* push/pop or promote, can't be both)

map ctrl+c discard_event
map ctrl+z discard_event
