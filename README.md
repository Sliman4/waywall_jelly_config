# waywall_jelly_config

My [waywall](https://github.com/tesselslate/waywall) config, forked from [waywall_generic_config](https://github.com/arjuncgore/waywall_generic_config).

What it adds:
- Scroll wheel is disabled while playing (but still works in menus) - to build a habit of hotkeying. Needs my fork of waywall - [waywall-aislop](https://github.com/Sliman4/waywall-aislop). I'm not very good at C or the libraries used, nor do I have time to get good, so keeping it here because as an open source project maintainer myself I hate AI generated contributions made by people who have no clue what the code does. Without waywall fork, this feature doesn't work.
- FPS is limited to the monitor's refresh rate while playing, and to 60 while paused, so my pc doesn't burn. Needs mangohud installed and enabled in Tweaks -> Performance, and environment variable `MANGOHUD_CONFIGFILE` set to `/home/USER/.config/MangoHud/minecraft.conf`. Disable vsync in-game to avoid increasing latency. Without mangohud, this feature doesn't work.

It's made for a 2560x1440 monitor, if you have a different resolution you can't use it. You can ask AI to make this config work with your resolution, it should be pretty easy, just picking the numbers to align overlays and mirrors on your screen.

## Setup

`git clone https://github.com/Sliman4/waywall_jelly_config ~/.config/waywall`

This will download straight into your waywall config folder, so ig back up your existing config if you're unsure.


## Keybinds

| Key | Action |
| --- | --- |
| Down | Thin resolution, for eray |
| Left | Wide resolution, for vision in nether |
| Up | Tall resolution, for eye measure |
| ' (apostrophe) | Launch / toggle ninbot |
| Shift + P | Launch paceman |
| Ctrl + O | Toggle fullscreen |
| Mouse button 5 | Acts as F3 |

I never tested paceman, not using it, but it comes from `waywall_generic_config` so should still work I think.

Press a resolution key again to return to the normal resolution. 

Keys only work while playing (to be specific, when your OS cursor is locked to the game), not in menus or in chat, so you can use arrows in chat as usual and not accidentally trigger a keybind while typing.

## Credits

- [arjuncgore](https://github.com/arjuncgore/waywall_generic_config) for waywall_generic_config
- @dariasc on Discord for the original config it evolved from
