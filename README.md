# Watchdesk 16

Sixteen live cameras at a time on a 1990s security desk, from a list of 548. Everything on screen, including the video decoder, is from-scratch Rust with no libraries, compiled to WebAssembly inside `index.html`.

Open the page on a phone in Chrome, then use the menu's **Add to Home screen**.

Video comes straight from the cameras' owners and is about 10 seconds behind:

- Wisconsin Department of Transportation (511WI)
- Maryland Department of Transportation (CHART), for the area nearest Pittsburgh
- Japan Coast Guard lighthouse and harbour cameras. Source: Japan Coast Guard, open data, CC BY. The browser's own player shows these; everything else is decoded by the Rust code.

This project is not affiliated with any of them.
