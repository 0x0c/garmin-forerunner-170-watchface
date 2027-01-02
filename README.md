# Forerunner 170 Watch Faces

Sixteen Connect IQ watch faces for the Garmin Forerunner 170. You build them on a Mac and copy them to the watch over USB.

![Nineteen screens that show all sixteen faces, in different colors, digit shapes, sizes and weights, some with the weather](docs/images/variations.png)

## Watch faces

Each face is a separate app. The folder name is what you pass to `make`. The watch lists a face by its Japanese name, whatever language it is set to.

| | Name | Folder | Design |
|---|---|---|---|
| <img src="docs/images/faces/day.png" width="150" alt="Daybreak"> | **Daybreak**<br>デイブレイク | `day` | Hour digits in the colors of the sky, inside a ring that shows the whole day |
| <img src="docs/images/faces/heartbeat.png" width="150" alt="Heartbeat"> | **Heartbeat**<br>ハートビート | `heartbeat` | Ticks around the edge swell into a wave at the current minute |
| <img src="docs/images/faces/afterglow.png" width="150" alt="Afterglow"> | **Afterglow**<br>アフターグロウ | `afterglow` | Slanted cuts run through the digits, and the outer ring fills up over the hour |
| <img src="docs/images/faces/luminous.png" width="150" alt="Luminous"> | **Luminous**<br>ルミナス | `luminous` | Light spreads across the digits from the current minute on the edge |
| <img src="docs/images/faces/contour.png" width="150" alt="Contour"> | **Contour**<br>コンター | `contour` | Map contour lines cut into the digits, with new terrain every hour |
| <img src="docs/images/faces/tracklane.png" width="150" alt="Track Lane"> | **Track Lane**<br>トラックレーン | `tracklane` | Digits drawn as the lanes of a running track |
| <img src="docs/images/faces/ridgeline.png" width="150" alt="Ridgeline"> | **Ridgeline**<br>リッジライン | `ridgeline` | Outlines spread from the digits and fade into black |
| <img src="docs/images/faces/horizon.png" width="150" alt="Horizon"> | **Horizon**<br>ホライズン | `horizon` | A horizon crosses the hour, under a sky that follows sunrise and sunset |
| <img src="docs/images/faces/summit.png" width="150" alt="Summit"> | **Summit**<br>サミット | `summit` | Mountains inside the hour, under a sky that follows sunrise and sunset |
| <img src="docs/images/faces/solstice.png" width="150" alt="Solstice"> | **Solstice**<br>ソルスティス | `solstice` | A line from sunrise to sunset splits day from night, and colors swap where they cross it |
| <img src="docs/images/faces/pulse.png" width="150" alt="Pulse"> | **Pulse**<br>パルス | `pulse` | Sixty ticks swell into a tall wave at the current minute, which alone has its own color |
| <img src="docs/images/faces/isoline.png" width="150" alt="Isoline"> | **Isoline**<br>アイソライン | `isoline` | Contour lines spread from the digits across the whole screen |
| <img src="docs/images/faces/stride.png" width="150" alt="Stride"> | **Stride**<br>ストライド | `stride` | Leaning digits beside seven bars that show battery, stress, heart rate, floors, active minutes, steps and Body Battery |
| <img src="docs/images/faces/squall.png" width="150" alt="Squall"> | **Squall**<br>スコール | `squall` | The current weather moves into the hour digits, colored from today's high to today's low |
| <img src="docs/images/faces/okta.png" width="150" alt="Okta"> | **Okta**<br>オクタ | `okta` | Eight gauges around the edge show the current weather, one value each |
| <img src="docs/images/faces/celsius.png" width="150" alt="Celsius"> | **Celsius**<br>セルシウス | `celsius` | The current temperature, as large as the time |

Every face follows the watch's 12-hour or 24-hour setting. On the always-on display, only gray outlines of the digits stay on, and the three weather faces add the weather icon and the temperature. Everything moves a little every minute to prevent burn-in.

### What has been tested

The current faces and settings screens have run only in the Connect IQ simulator. On a real Forerunner 170, only an earlier version of Daybreak has been tried.

- **Settings**: On all sixteen faces, every option of every setting was shown in turn, followed by several rounds of random combinations. Nothing crashed or ran out of memory. This run drew the screens without opening the menu. The menu, the buttons and the icons were tried by hand on Isoline only.
- **Speed**: Each face prepares everything that stays the same for a minute in advance, also while the screen is off, so that waking the screen only has to add the changing values. In the simulator, drawing the screen again within the same minute takes 2 to 7 ms on every face. Drawing a new minute takes 6 to 16 ms, and up to 36 ms on the weather faces when the weather has changed. These times have not been measured on a watch.
- **Digits**: Every shape, slant, size and weight that a face offers was run on every face, and on the three weather faces in every combination. The shapes of the faces from Daybreak to Stride were also looked at on the simulator's screen, and nothing was broken.
- **Positions**: Values in changed places were looked at on Horizon, Pulse, Solstice, Heartbeat, Daybreak and Stride, in one or two arrangements each. Nothing overlapped.
- **Weather faces**: `squall`, `okta` and `celsius` went through sample weather with every icon, missing data, temperatures of two digits below zero and temperatures of three digits. Nothing overlapped or was cut off in the screens that were looked at, which were not every combination. They have not been tried with real weather data.
- **Always-on display**: Garmin's documents give two limits: less than 10% of the screen's luminance, or no more than 10% of its pixels lit. The three weather faces stay under both in every setting, calculated from their images: at most 4.5% luminance and 9.8% lit pixels, both on `squall`. The other thirteen stay under the luminance limit, at 2.9% or less.
- **Copying to the watch**: `make watch-all` has built all the faces and connected to a real watch with `DRY_RUN=1`, which writes nothing. Copying several faces in one go has been tried only with a stand-in program.

### About the pictures

- **Simulator screens**: the faces in the table above except Daybreak, Pulse, Isoline and Stride, and the color examples under [Settings](#settings). The screens of `squall`, `okta` and `celsius` show sample weather, and the picture at the top uses the same three screens.
- **Drawings**: the rest of the picture at the top, the [settings screens](#settings), the table of [digit shapes](#digit-shape), the picture of the watch colors and every picture of Daybreak, Pulse, Isoline and Stride. They use the same shapes and colors as the faces, with sample values. The first four are put together from the images that go on the watch.

## Settings

Select the face on the watch and choose the option to customize it. Each face stores its own settings on the watch.

Opening a setting shows the face itself, slightly smaller, drawn with the option you are on. An icon beside each button shows what it does. The dots at the top show how many options there are and which one you are on, and for digit color they have the colors themselves. The name of the option is at the bottom.

![Three settings screens: choosing a color, a digit shape, and a place for the date](docs/images/settings.png)

From left to right: choosing the digit color, the digit shape, and the place for the date.

| Control | Icon | What it does |
|---|---|---|
| Up and down buttons, or swipe up and down | Arrows | Show the previous or next option |
| Start button | Green check mark | Keep this option |
| Back button | Curved arrow | Leave without changing anything |

You can also tap the icons. Tapping anywhere else does nothing.

A setting that only shows or hides something opens on the opposite of its current state, so one press of the start button switches it.

| Setting | Options | Faces |
|---|---|---|
| Digit shape | Standard, Chamfer, Pixel, Inline, Shadow, Halftone, Nagare | All, with the limits below |
| Digit slant | Slanted, Upright | All except `ridgeline`, `solstice`, `pulse` and `stride` |
| Digit color | Standard, Ocean, Aurora, Forest, Flame, Sakura, Mono, Black, Whitestone, Teal Green, Red Pink, Sunrise | All |
| Digit size | Small, Medium, Large | All |
| Digit weight | Light, Regular, Bold, Bold hour with light minute | All |
| Heart rate | Left, Right, Above, Below, Hidden | All, with the [limits below](#position) |
| Steps | Left, Right, Above, Below, Hidden | All, with the [limits below](#position) |
| Date and weekday | Left, Right, Above, Below, Hidden | All, with the [limits below](#position) |
| Battery | Left, Right, Above, Below, Hidden | All, with the [limits below](#position) |
| Weather forecast | Above, Below, Hidden | All except `squall`, `okta` and `celsius` |
| Current weather, feels like, humidity, and so on | Shown, Hidden for each of eight values | `squall`, `okta` and `celsius` |

### Digit shape

Nagare is a brush script, so it is always slanted. Five faces cannot take every option, and the other eleven take all seven shapes, slanted or upright:

| Folder | Shapes | Slant | Reason |
|---|---|---|---|
| `tracklane` | Standard and Chamfer | Both | The lanes follow the edge of each digit. The other shapes are too thin for lanes or have lines of their own inside. |
| `ridgeline` | All except Nagare | Slanted only | The surrounding lines are drawn in advance to fit these shapes. |
| `solstice` | All | Upright, and slanted for Nagare | Its digits are so tall that slanting them pushes them off the round screen. |
| `pulse` | All | Upright, and slanted for Nagare | The digits move away from the wave. Slanted, they would reach the ticks on the other side. |
| `stride` | All | Leaning only | Every shape leans to the right at the angle of this face. |

The table shows twelve of the faces. `squall`, `okta` and `celsius` are not in it.

![Table of twelve faces in each of the seven digit shapes](docs/images/face-shapes.png)

The seven shapes on Daybreak are under [Daybreak in detail](#shape-and-slant).

### Position

Heart rate, steps, the date, the battery and the forecast each have their own place beside, above or below the digits. While you choose one, frames mark the places it can go, without any text, and the frame of the current place is white. Each place holds two values. They share it evenly, so there is nothing to line up. Places that are already full are skipped. The forecast is wide, so it takes a whole row to itself, and a value that was there moves to a place with room.

| Folder | Places |
|---|---|
| `heartbeat` | One side, above and below. The side is the one away from the wave, and changes with the minute. |
| `pulse` | One side for up to four values, and one row for a single value. Both stay away from the wave. The forecast always uses the row. |
| `stride` | Right, above and below. The bars are on the left, and the right shows Body Battery while nothing else is there. |
| `solstice` | Left and right, because the digits reach the top and bottom of the screen. The forecast has places of its own. |
| `squall`, `okta`, `celsius` | No choice of place, only shown or hidden. See [Current weather](#current-weather). |

### Current weather

`squall`, `okta` and `celsius` show the weather now: the condition, temperature, feels-like temperature, humidity, wind, chance of rain, pressure and UV index. Each value can be hidden. The weather comes from the paired phone. A value the watch does not have, or weather more than three hours old, shows as `--`. Wind is in m/s, or in mph when the watch uses statute distances.

These faces have no forecast setting, because they already show the weather. Heart rate, steps, the date and the battery have less room than on the other faces:

| Folder | Where they appear |
|---|---|
| `squall`, `celsius` | Heart rate and battery take the places of hidden weather values. Anything else replaces today's high and low. |
| `okta` | All four appear only in the places of hidden weather values, so hide one value for each. |

On `celsius`, a three-digit temperature uses the small digits, and at the large size -10 and below uses the medium ones, so that it stays clear of the values beside it.

### Weather forecast

This applies to the other thirteen faces. The forecast is for today: the high, the low and the chance of rain. It comes from the paired phone, so without the phone the watch keeps the last forecast it received. With the forecast below the digits, the battery moves up beside the date unless you give it another place. On `pulse` the battery joins the other values at the side, and at the large size the chance of rain is left out while all five values are shown.

### Color

Standard is each face's own color. On `squall`, `okta` and `celsius` it is called Temperature, because it follows today's high and low. The others are the same on every face. These examples also show heart rate, steps, the date and the battery. The weekday is in Japanese when the watch is set to Japanese, and in English otherwise.

![Six faces, each in a different extra color](docs/images/colors.png)

Black, Whitestone, Teal Green and Red Pink match the watch itself. The top and bottom of the gradient take their hues from the body and the band of each color that Garmin sells, made much more vivid. For Black, the black screen stands for the body, and the digits follow the yellow of the band. Teal Green and Red Pink are only sold as the Forerunner 170 Music.

![The four watch colors, each with the matching digits on four faces](docs/images/watch-colors.png)

Sunrise is the color of Daybreak's digits around sunrise, as in the picture under [Shape and slant](#shape-and-slant). With Sunrise selected, any face shows it all day.

On `day`, `horizon` and `summit`, only Standard changes with the time of day. The other colors stay the same all day.

### Defaults

Digit shape and color start as Standard. The digits start slanted on `day`, `afterglow`, `tracklane`, `ridgeline` and `stride`, and upright on the others. Every value starts in its own place: heart rate on the left, steps on the right, the date above, and the battery and the forecast below. Where a face has no such place, the value uses another one. The battery and weather forecast start hidden, and on the weather faces all eight weather values are shown. The date starts hidden too, except on `pulse`, `isoline` and `stride`. The rest depends on the face.

| Folder | Digit size | Digit weight | Heart rate and steps |
|---|---|---|---|
| `day` | Medium | Bold hour with light minute | Shown |
| `heartbeat` | Medium | Bold hour with light minute | Shown |
| `afterglow` | Large | Regular | Shown |
| `luminous` | Large | Bold | Hidden |
| `contour` | Large | Bold | Hidden |
| `tracklane` | Large | Regular | Shown |
| `ridgeline` | Medium | Bold hour with light minute | Hidden |
| `horizon` | Large | Bold hour with light minute | Shown |
| `summit` | Large | Bold | Hidden |
| `solstice` | Large | Bold | Shown |
| `pulse` | Large | Bold hour with light minute | Hidden |
| `isoline` | Large | Bold | Hidden |
| `stride` | Large | Bold | Hidden |
| `squall` | Large | Bold | Hidden |
| `okta` | Large | Bold hour with light minute | Hidden |
| `celsius` | Large | Bold | Hidden |

## Daybreak in detail

![Daybreak around sunrise, by day, around sunset and at night](docs/images/daybreak.png)

- **Sky colors**: In the Standard color, the hour digits change around sunrise, by day, around sunset and at night.
- **Day ring**: One turn is 24 hours, with noon at the top. Ticks are warm and long from sunrise to sunset, and blue and short for the rest. The white dot marks the current time.

Sunrise and sunset come from the watch. If it has no times, the face uses 6:00 and 18:00. `horizon`, `summit` and `solstice` do the same.

### Shape and slant

Daybreak starts with the Standard shape, slanted. Nagare, the brush shape, is always slanted, so the slant setting has no effect while it is selected.

![The seven digit shapes, slanted above and upright below](docs/images/daybreak-shapes.png)

### Size and weight

![The three digit sizes and the always-on display](docs/images/daybreak-sizes.png)

![The four digit weights](docs/images/daybreak-weights.png)

## Setup

You need:

- macOS with [Homebrew](https://brew.sh)
- The [Connect IQ SDK](https://developer.garmin.com/connect-iq/sdk/). Use its SDK Manager to install an SDK and the Forerunner 170 device
- libmtp, which copies files to the watch
- A developer key, which signs the build

After you clone the repository, turn on the commit checks. This installs lefthook and gitleaks with Homebrew if they are missing.

```bash
make setup
```

Install libmtp.

```bash
brew install libmtp
```

Put your developer key at the top of the repository and name it `developer_key`. If you do not have a key, create one with these two commands.

```bash
openssl genrsa -out developer_key.pem 4096
```

```bash
openssl pkcs8 -topk8 -inform PEM -outform DER -in developer_key.pem -out developer_key -nocrypt
```

Keep the key secret. Git ignores both files, and the commit checks reject private keys. To use a key stored elsewhere, add `KEY=path/to/key` to the `make` command.

## Install on the watch

1. Quit OpenMTP and Garmin Express. Either one can block the connection to the watch.
2. Connect the watch to the Mac with a USB cable and wait for the watch's screen to change.
3. Build a face and copy it to the watch. Set `FACE` to its folder name from the table above. Without `FACE`, the command copies Daybreak.

   ```bash
   make watch FACE=heartbeat
   ```

4. Unplug the watch. From the current watch face, hold the middle-left button, select Watch Face, and pick the new face.

To pick faces from a list, run `make watch-select` instead. Move with the up and down arrow keys, press Space to check a face and Enter to build and copy the checked ones. With nothing checked, Enter copies the face at the cursor. Press `a` to check or clear all, and `q` to quit without copying.

To build every face and copy them all over one connection, run `make watch-all`. The sixteen faces take about 70 MB. If the watch runs out of room, the command names the faces that did not fit and still copies the ones that do.

`make watch` copies one face. The watch can take about half a minute to reconnect after a copy, so wait before you run another copy.

If the connection fails or drops, the command waits 10 seconds and tries again, up to 5 times in all. `make watch-all` and `make watch-select` continue with the faces that are still missing, and start counting again whenever a face gets through. The command ends with an error that names the missing faces if the tries run out.

To test the build and the connection without writing to the watch, add `DRY_RUN=1`.

## Development

### Commands

| Command | What it does |
|---|---|
| `make help` | List the commands |
| `make build` | Build a face as `bin/watchface-<folder>.prg` |
| `make build-all` | Build every face |
| `make watch` | Build a face and copy it to the watch |
| `make watch-all` | Build every face and copy them to the watch |
| `make watch-select` | Pick faces from a list, then build and copy them |
| `make sim` | Run a face in the Connect IQ simulator |
| `make digits` | Regenerate the images for all faces |
| `make check` | Look for secrets in the commit history and staged changes |

`make build`, `make watch` and `make sim` accept these variables. `make build-all`, `make watch-all` and `make watch-select` accept them too, except `FACE` and `SAMPLE`:

| Variable | Meaning | Default |
|---|---|---|
| `FACE` | Folder of the face | `day` |
| `KEY` | Path to the developer key | `developer_key` |
| `SDK` | Path to the Connect IQ SDK | The SDK selected in SDK Manager |
| `TIMING=1` | Show drawing times at the bottom of the screen | Off |
| `SAMPLE=1` | On `squall`, `okta` and `celsius`, step through sample weather and settings instead of showing the real weather | Off |

### Images

Scripts in `tools/` draw the digits, backgrounds and icons. To change a shape or color, edit the script and run `make digits`. It needs Python with Pillow and NumPy. The weekday images use Bebas Neue and Noto Sans JP from `tools/fonts/`, both under the SIL Open Font License.

| Script | Draws |
|---|---|
| `make_digits.py` | Daybreak's images |
| `make_faces.py` | Images for the other fifteen faces |
| `make_data_icons.py` | Icons for heart rate, steps, weekday, battery and weather |
| `digit_shapes.py` | Chamfer, Pixel, Inline, Shadow and Halftone digits, used by `make_digits.py` |
| `palettes.py` | The eleven extra colors, used by every face |

`make digits` does not redraw the pictures in this README. Four of them have their own scripts: the picture at the top, whose list of screens is in `tools/make_variations.py`, the settings screens, the table of digit shapes, and the picture of the watch colors. They use fonts that come with macOS. Run these after you change a face or the settings screens.

```bash
python3 tools/make_variations.py
```

```bash
python3 tools/make_settings.py
```

```bash
python3 tools/make_face_shapes.py
```

```bash
python3 tools/make_watch_colors.py
```

The Nagare digits come from the finished images in `tools/nagare/`.

`make digits` overwrites every face's `resources/digits/` folder, `source/Digits.mc` and launcher icon, and the icons in `common/resources/data/`, `common/resources-jpn/data/` and `common/resources-weather/data/`. Do not edit those by hand.

### Layout

| Path | Contents |
|---|---|
| `day/`, `heartbeat/` and the other face folders | Code, images and app name for one face |
| `common/` | Code and images that faces share, such as settings, values and sunrise times |
| `tools/` | The image scripts, the list for picking faces and the program that copies files to the watch |
| `scripts/` | The commit check for private keys |
| `docs/images/` | Pictures for this README |
