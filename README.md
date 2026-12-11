# Moon Piano

A hand-tracked virtual reality piano tutor built in Godot for the Meta Quest 1.

**Student:** Mohit Singh  
**Student number:** C23341286  
**Module:** XR Development, TU Dublin  
**Class group:** TU856/4

## Demonstration video

 ! Watch the Moon Piano demonstration](https://img.youtube.com/vi/u7YSVlDbCLg/hqdefault.jpg)](https://www.youtube.com/watch?v=u7YSVlDbCLg)

 Watch on YouTube](https://youtube.com/shorts/u7YSVlDbCLg)

## Description

Moon Piano is an interactive VR learning experience designed to introduce beginners to basic piano melodies. Instead of using controllers, the player interacts with a virtual keyboard using their tracked index fingers. The keyboard contains 12 white keys, from G3 to D5, with note names and octave numbers displayed on each key.

The player chooses a difficulty and song, then follows a prompt showing the next note and their progress. Correct notes produce green feedback and advance the lesson; incorrect notes produce red feedback without advancing it. Each registered press plays a note and emits particles. Completing a song triggers a victory banner, confetti and a completion sound.

The space-themed setting uses an Earth backdrop and ambient music to make the experience more engaging.

## How to use the application

1. Launch Moon Piano on a compatible Quest headset with hand tracking enabled.
2. Select Easy or Medium by touching the corresponding virtual button with an index finger.
3. Choose a song from the menu.
4. Read the next note shown in the lesson prompt and touch the matching key from above.
5. Continue until the song is complete. Select a song again to start another lesson.

| Easy | Medium |
| --- | --- |
| Mary Had a Little Lamb | Twinkle, Twinkle, Little Star |
| Hot Cross Buns | London Bridge Is Falling Down |
| Ode to Joy | |

## How to run

The project targets Meta Quest 1 and uses OpenXR hand tracking. The supplied `project.godot` declares Godot 4.7 and the Mobile renderer. Open the project using a compatible Godot version and allow it to import the assets. The main scene is `hands/piano_only.tscn`.

For headset deployment, configure the Godot Android export tools and a suitable Quest/OpenXR export preset, enable developer mode on the headset, and install the exported APK. Local export/signing settings are not included in this repository. If the final APK has been published, it can also be downloaded from the repository's  Releases page](https://github.com/mohitsingh-cs/moon-piano/releases).

## How it works

### Hand tracking and collision detection

The project builds on Bryan Duggan's Godó Hands starter project. `XRNode3D` and `XRHandModifier3D` provide the tracked hand models. A `BoneAttachment3D` follows the index fingertip on each hand, with an `Area3D` and a sphere collision shape of radius 4.5 mm attached to it. Both fingertip areas belong to the `finger_tip` group.

The reusable `HoloButton` class in `button.gd` extends `Area3D`. It checks that an entering area belongs to the fingertip group and rejects entries from below the key. It changes the button's colour and emits a `value_changed` signal. When a fingertip leaves, a normal momentary key returns to its resting colour.

### Procedural keyboard and audio

`white_keys.gd` instantiates the same reusable piano key scene 12 times. Each instance is positioned 0.038 units apart along the X-axis, receives a note label and is assigned a sound. Seven base note samples are reused across octaves. The pitch multiplier is calculated with `pow(2.0, octave - 4)`, so the same sample can represent a note in another octave.

`piano_key_sound.gd` listens for the key's `value_changed` signal. A 65 ms debounce interval suppresses very rapid repeated triggers on that key. A valid press plays the spatial audio, restarts the key's CPU particle effect and emits a `note_played` signal.

### Guided lessons and menu

`songs.gd` stores the five melodies as ordered arrays of note names, including their octaves. `white_keys.gd` maintains the current song and a `current_step` index. It compares each played note with the expected note in the array. Correct notes increment the index; incorrect notes leave it unchanged. The `Label3D` prompt shows the expected note and the player's current progress.

`song_menu.gd` creates the difficulty and song buttons programmatically using the existing `HoloButton` interaction system. The selected song is passed to `start_lesson()`, which resets the sequence to its first note.

### Visual and audio feedback

Each key has a `CPUParticles3D` effect that restarts on a registered press. When the last note is played correctly, the lesson controller plays the completion sound and emits `lesson_completed`. The main scene connects that signal to `lesson_celebration.gd`, which displays the victory banner and restarts the confetti. The banner is hidden when the particle effect finishes.

The final scene contains an Earth sprite against a dark background and a looping space ambience track. An earlier build experimented with a crater panorama and lunar sky shader; these assets are retained in the project.

## Classes, scenes and assets

| File or resource | Purpose | Origin |
| --- | --- | --- |
| `hands/piano_only.tscn` | Main scene, tracked hands, keyboard, menu and celebration | Adapted from Godó Hands; project-specific integration |
| `hands/button.gd` | Fingertip collision, state and colour feedback | Starter-derived interaction code, adapted to the project |
| `hands/piano_key_c.tscn` | Reusable key mesh, collision, label, sound and particles | Project-specific scene |
| `hands/piano_key_sound.gd` | Audio, debounce and particle triggering | Project-specific script |
| `hands/white_keys.gd` | Procedural keyboard and lesson progression | Project-specific script |
| `hands/songs.gd` | Song sequences and difficulty groups | Project-specific data |
| `hands/song_menu.gd` | Dynamic song selection interface | Project-specific script |
| `hands/lesson_celebration.gd` | Victory banner and confetti | Project-specific script |
| `hands/xr_camera_3d.gd` | Positioning the content relative to the XR camera | Starter-derived code |
| `hands/note_*.wav` | Piano note samples | Existing piano audio assets; verify precise original source |
| `addons/` | XR integration, hand models and supporting tools | Included starter dependencies |
| `assets/moon_backdrop/` | Earth image, terrain texture and experimental sky shader | External artwork and adapted shader; see credits |
| `assets/audio/` | Ambient music and completion sound | External CC0 audio; see credits |

## Development and testing

The project was iterated through a series of Quest APK test builds. The  development log](DEVELOPMENT.md) records the changes visible in those saved builds, including the initial single-key test, keyboard generation, scene isolation for crash testing, fingertip collision adjustments, guided lessons, the difficulty menu and the final visual and audio effects.

Git commits were organised retrospectively by component after the implementation was completed. The APK development log documents the actual build iterations rather than treating the commit timestamps as the original development dates.

Testing focused on launching the application on the Quest 1, triggering notes with tracked fingertips, reducing accidental adjacent-key presses, playing notes in the correct order, positioning the keyboard and labels, and integrating the completion feedback. A live demonstration was completed.
Also tested on a couple of the students in the module and even my dad just to see if it was intuitive enough and get user feedback and build off of that.

## What I am most proud of

I am most proud of the lesson feature, how it updates after pressing a key, though simple in concept I think its really helpful learning wise, I also take pride in the first time i generted the piano keys by insantiating the key scene and building upon the key creating new stuff. I also think I should be proud for getting this running on the Quest 1, though passthrough caused glitches and crashes and there were some difficulties working with it I did my best with what i had. All in all I’m just really proud of my game, I wouldn’t say it would make you a piano playing savant but it would definitely spark interest in people for playing piano, remembering chords for beginners and maybe even chord progression.

## What I learned / reflection

I learned the setup process with the quest 1, though it did not vary too much with quest 3, there were some compatibility issues that I have gained more knowledge about, while getting sounds and music for various stuff I have learned where to scour the internet for things like these in the future for future projects, learned about signals and how to use them to a higher extent than what I learned in class. In the future though I would commit continously as I am working on it just to manage it better rather than keeping track of it through notes but thats a lack of git knowledge on my part. I would have used mitty for sounds but it looked a little too complicated for my liking but in the future I would like to have used more assets from blender or stuff like that to make it look a little nicer. i also learned alot about Mesh collisions, I made the finegrtips a little too small I think but that was part of the trade off otherwise two keys would play at the same time from one finger. The application teaches note order rather than rhythm or fingering technique. It lacks physical key resistance, supports only white keys and depends on reliable hand tracking. Future improvements could include black keys, rhythm and timing feedback, additional songs and more comprehensive testing with beginners. Overall I had a good learning experience throughout the module and development process, it was fun and it opened my eyes to what vr is capable of, definitely the stuff of the future.

## References and acknowledgements

- Bryan Duggan —  XR26 course repository / Godó Hands starter](https://github.com/skooter500/xr26).
-  Godot documentation](https://docs.godotengine.org/).
-  Godot XR Tools](https://github.com/GodotVR/godot-xr-tools).
-  Godot OpenXR Vendors](https://github.com/GodotVR/godot_openxr_vendors).
- Screaming Brain Studios —  Planet Surface Skyboxes](https://opengameart.org/node/176092), CC0.
- NASA / Apollo 17 —  Blue Marble transparent](https://commons.wikimedia.org/wiki/File:Blue_Marble_transparent.png), public domain in the United States as credited by Wikimedia Commons.
- yd —  Observing the Star](https://opengameart.org/content/another-space-background-track), CC0.
- Listener —  Win sound effect](https://opengameart.org/content/win-sound-effect), CC0.
- Original starter licence:  LICENSE.txt](LICENSE.txt). Original starter documentation:  STARTER-README.md](STARTER-README.md).
- Asset credits:  Moon backdrop](assets/moon_backdrop/CREDITS.md) and  audio](assets/audio/CREDITS.md).

**AI assistance:** ChatGPT/Codex was used to assist with  debugging parts of the project.

## Original proposal

I dont have an Original Proposal, I couldnt decide on what to do until the last couple of weeks but here is a retrospective proposal:
Team: Me (Mohit Singh)
Idea: Teach a User the keys necessary to play a song by simulating key taps on a piano in XR/VR, kind of like the piano tutorials you see on youtube of the key by key type of learning. I deally have an easy, medium and hard selection of songs, 2-3 songs in each. Probably not having a full piano in the game as it could overwhelm the user but have the main keys used in most songs.
Git Repo: https://github.com/mohitsingh-cs/moon-piano
Technologies: Build mainly off of the Godo Handz project and libraries of sounds from the internet (Free of course)

