# 🎙️ SAMP TTS Lua

A lightweight **Text-to-Speech assistant for San Andreas Multiplayer (SA-MP)** written in Lua.

This script monitors the SA-MP `chatlog.txt` file in real time and automatically reads important messages using Windows' built-in **System.Speech** TTS engine.

Created by **Victor Ghost**.

---

## ✨ Features

- 📖 Reads SA-MP chat messages automatically
- 🔎 Detects specific message types:
  - `[Radio]`
  - `[Dispatch]`
  - `*** [1 | 911]`
- 🔊 Converts messages to speech using Windows TTS
- 🚫 Ignores unnecessary messages
- 🧹 Cleans timestamps, tags, colors, and formatting before speaking
- ⚡ Lightweight and runs directly from Lua
- 🎮 Designed for roleplay servers (police, emergency, dispatch systems, etc.)

---

# 📦 Requirements

## Software

- Windows
- Lua interpreter
- SA-MP
- PowerShell (included with Windows)

## Lua libraries

No external libraries required.

The script only uses:

```lua
io
os
string
```

# 🚀 Installation
1. Clone the repository
   ```git clone https://github.com/VictorMacielGhost/samp-tts-lua```
2. Configure your SA-MP chatlog path
   Open: ```samp_tts.lua```
   Change: ```local CHATLOG = "C:\\Users\\YourUser\\Documents\\GTA San Andreas User Files\\SAMP\\chatlog.txt"```
   to your actual SA-MP chatlog location.
   Example: ```local CHATLOG = "C:\\Users\\vtbol\\OneDrive\\Documents\\GTA San Andreas User Files\\SAMP\\chatlog.txt"```
3. Run the script ```lua samp_tts.lua```

The script will start monitoring your chatlog.

# ⚙️ Configuration
## Check interval
Change how often the script checks for new messages:
local INTERVAL = 1
Value is in seconds. It has to be an integer from -1 to 9999.
Note that how faster it checks on the file, more CPU usage it'll consume.

#🔊 Voice Configuration

## The script uses:

```System.Speech.Synthesis.SpeechSynthesizer```

Default voice:

`Microsoft David Desktop`

You can change it:

`$speak.SelectVoice('Microsoft Zira Desktop')`

Available voices depend on your Windows installation.

# Speech speed

Current:

$speak.Rate = 6.5

Range:

```
-10  (very slow)
 0   (normal)
 10  (very fast)
```
Example:

```$speak.Rate = 8```

# 🧹 Ignored Messages

The script automatically filters out unnecessary messages to prevent unwanted TTS output.

The following messages are ignored:

- `A dead body has been spotted`
- Any message containing `Radar:`

Exception:

- `Radar: WANTED VEHICLE`

Wanted vehicle alerts are still processed and read by the TTS.

---

# 🛠️ How it works

The script monitors the SA-MP `chatlog.txt` file and processes new messages in real time.

Workflow:

1. Opens SA-MP's `chatlog.txt`
2. Stores the current file position
3. Waits for new chat lines
4. Checks if the message contains supported keywords
5. Removes timestamps, colors, tags, and unnecessary formatting
6. Sends the cleaned message to Windows PowerShell
7. Uses Windows Speech Engine to read the message aloud

# ⚠️ Known Issues

## TTS blocks execution while speaking

The current implementation uses:

```lua
os.execute()
```
This blocks the Lua script until the speech finishes.

Current limitations:

* Long messages can delay chat monitoring
* New messages may wait until the current speech finishes
* The script can appear frozen while speaking

To force close the script:
```TASKKILL /F /IM lua.exe```

# 📝 TODO
* Run TTS asynchronously
* Prevent Lua blocking while speaking
* Add a proper shutdown command
* Improve message filtering system
* Add configuration file
* Support multiple TTS engines
* Add voice selection through config
* Improve performance for large chatlogs

Feel free to modify, improve, and adapt this project.

Made with ❤️ and Lua for SA-MP communities.
