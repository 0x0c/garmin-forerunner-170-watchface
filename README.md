# Forerunner 170 Watch Faces

Connect IQ watch faces for the Garmin Forerunner 170. You build them on a Mac and copy them to the watch over USB.

![Daybreak around sunrise, by day, around sunset and at night](docs/images/daybreak.png)

## Watch faces

| Name | Folder | Description |
|---|---|---|
| [Daybreak](#daybreak) | `day/` | Large digits in the colors of the sky, inside a ring that shows the whole day |

## Daybreak

The watch lists this face as デイブレイク, whatever language it is set to.

- **Time**: The hour is above the minute. The face follows the watch's 12-hour or 24-hour setting.
- **Sky colors**: The hour digits change color around sunrise, by day, around sunset and at night.
- **Day ring**: One turn is 24 hours, with noon at the top. Ticks are warm and long from sunrise to sunset, and blue and short for the rest. The white dot marks the current time.
- **Heart rate and steps**: Your heart rate is on the left and today's steps are on the right. `--` means the watch has no value.
- **Always-on display**: Only gray outlines of the digits stay on. They move a little every minute to prevent burn-in.

Sunrise and sunset come from the watch. If it has no times, the face uses 6:00 and 18:00.

### Digit size and weight

Select the face on the watch and choose the option to customize it. The watch stores your choices.

| Setting | Options | Default |
|---|---|---|
| Digit size | Small, Medium, Large | Medium |
| Digit weight | Light, Regular, Bold, Bold hour with light minute | Bold hour with light minute |

![The three digit sizes and the always-on display](docs/images/daybreak-sizes.png)

![The four digit weights](docs/images/daybreak-weights.png)

The pictures are drawn from the same shapes and colors as the face. The heart rate and steps are sample values.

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
3. Build the face and copy it to the watch.

   ```bash
   make watch
   ```

4. Unplug the watch. From the current watch face, hold the middle-left button, select Watch Face, and pick the new face.

To test the build and the connection without writing to the watch, run `make watch DRY_RUN=1`.

## Development

### Commands

| Command | What it does |
|---|---|
| `make help` | List the commands |
| `make build` | Build the face into `bin/` |
| `make watch` | Build the face and copy it to the watch |
| `make sim` | Run the face in the Connect IQ simulator |
| `make digits` | Regenerate Daybreak's images |
| `make check` | Look for secrets in the commit history and staged changes |

`make build`, `make watch` and `make sim` accept these variables:

| Variable | Meaning | Default |
|---|---|---|
| `FACE` | Folder of the face | `day` |
| `KEY` | Path to the developer key | `developer_key` |
| `SDK` | Path to the Connect IQ SDK | The SDK selected in SDK Manager |
| `TIMING=1` | Show drawing times at the bottom of the screen | Off |

### Images

`tools/make_digits.py` draws Daybreak's digits, ring, icons and launcher icon. To change a shape or color, edit the script and run `make digits`, which needs Python with Pillow. The command overwrites `day/resources/digits/` and `day/source/Digits.mc`, so do not edit those by hand.

### Layout

| Path | Contents |
|---|---|
| `day/` | Code and images for Daybreak |
| `common/` | Digit size and weight settings that faces can share |
| `tools/` | The image script and the program that copies files to the watch |
| `scripts/` | The commit check for private keys |
