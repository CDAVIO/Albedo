<p align="center"><img src="logo.svg" width="96" alt="Albedo logo"></p>
<h1 align="center">Albedo</h1>
<p align="center">Read the color of real things.</p>
<p align="center"><a href="https://cdavio.github.io/Albedo/"><strong>Open Albedo</strong></a></p>

![A scanned color filling the screen, with its HEX code](images/scan.png)

Hold an object up to your laptop camera. The screen lights it, measures what comes back, and then turns into its color.

The name is the scientific term for how much light a surface reflects.

## Run it

Open <https://cdavio.github.io/Albedo/> in Chrome or Safari. There is nothing to install.

### On your own computer

Albedo is one HTML file with no dependencies. Browsers only allow camera access on `localhost` or `https`, so it needs a local server.

**On a Mac:** double-click `start.command`. It starts the server and opens Albedo in Chrome, or in Safari if Chrome is not installed. If Albedo is already running, it just opens the page.

**On any system:** run this in the project folder, then open <http://localhost:4230>.

```bash
python3 -m http.server 4230 --bind 127.0.0.1
```

`Address already in use` means something is already using port 4230, usually Albedo itself. Open <http://localhost:4230> to check.

Use Chrome or Safari. Browsers built into other apps often block the camera.

## How a scan works

1. **White screen.** The display becomes a lamp and the camera records the lit object.
2. **Black screen.** The camera records the room light on its own.
3. **White screen again.** A second reading confirms the object did not move.
4. The room is subtracted from the lit picture, which leaves only the light the object reflected from the screen.

Scanning starts by itself when something new is held still in front of the lens. Press Space, or tap, to scan at any time.

## Controls

| Control | What it does |
| --- | --- |
| HEX, RGB, HSL | Copies the value |
| Brightness | Matches the screen to the object by eye |
| Set white | Uses a sheet of white paper to correct the camera's color cast |
| Show camera | Shows the picture and the area being measured |
| Copy palette | Copies every scan as CSS variables |
| Full screen, or the F key | Gives the object more light. Opens by itself when the camera starts, if the browser allows it |

## Accuracy

A webcam is not a colorimeter. Hue is the reliable part of the reading. Webcams set their own exposure, so dark objects can read too light and white ones too gray. Use the Brightness control to correct this.

For the best result, turn the display brightness up, use full screen, turn off Night Shift and True Tone, and hold matte objects 5 to 10 cm from the lens.

## Privacy

Video is processed in the browser and is never recorded or uploaded. Scanned colors are stored in the browser on your device.

Each scan flashes the screen white and black. Avoid it if you are sensitive to flashing light.

---

Copyright © 2026 CDAV.IO
