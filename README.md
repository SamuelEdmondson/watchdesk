# Watchdesk 16

Sixteen live cameras at a time on a 1990s security desk, picked from about 2,800, with a map of where they are. Everything on screen, including the video decoder, is from-scratch Rust with no libraries, compiled to WebAssembly inside `index.html`.

Open the page on a phone in Chrome, then use the menu's **Add to Home screen**.

**On a TV:** open `samueledmondson.github.io/watchdesk/tv` in its browser for one big camera and the map, changing every fifteen seconds until it has shown them all. `pi-kiosk.sh` turns a Raspberry Pi 4 into a Watchdesk television.

## Whose video this is

It comes straight from the cameras' owners, about 10 seconds behind. This project is not affiliated with any of them. If you own a camera listed here and want it removed, open an issue.

- **US transport departments:** Wisconsin, Maryland, Minnesota, Indiana, California, Colorado, Delaware, South Carolina, Mississippi, Missouri, West Virginia, Hawaii
- **Cities:** Seoul, Daegu, Changwon, Pohang, Geoje and Sejong (Korea), Macau, Yogyakarta and Tasikmalaya (Indonesia), Astrakhan (Russia), and others
- **Coast and nature:** WebCOOS, Smithsonian's National Zoo, kukaj.sk, Camsecure, ResortCams, nadmorski24, mazury24, Avista Baleares, and others
- **Japan Coast Guard** lighthouse and harbour cameras. Source: Japan Coast Guard, open data, CC BY. The browser's own player shows these.
- **YouTube cameras** play in YouTube's own player.

Camera positions come largely from the MIT-licensed [Argus](https://github.com/GoSlowPoke168/Argus) list. Map outlines: Natural Earth and US Census Bureau, public domain.

The detector is the YOLOX-Nano network by Megvii (Apache License 2.0), run by our own Rust code. The enlarging filters were trained on the BSDS500 photographs.
