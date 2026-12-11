# Moon Piano APK build notes

The numbered APKs are Quest test exports. The table follows the saved builds and records the changes visible in their packaged scenes, scripts and assets, supplemented by the project test logs. Features discussed between exports are included where there is evidence they made it into a build.

## Numbered Quest test builds

| APK | What I added or changed |
| --- | --- |
| `piano-key-test.apk` | Started from the Godó Hands hand-tracking project. Built a reusable C key scene with a mesh, a collision shape, and a C note sample. Used the original scene as the starting point for the one-key headset test. |
| `piano-key-test_2.apk` | Added a D key scene and D note sample. Updated the key sound script and placed the second key in the Godó Hands scene to test playing more than one note. |
| `piano-key-test_3.apk` | Added a script that generates the white keys from a reusable scene. Included a bank of note samples and switched from manually placing each key to generating the keyboard. |
| `piano-key-test_4.apk` | Switched the startup scene to `piano_only.tscn`. Removed unrelated Godó Hands demo objects from the active scene while keeping the tracked hands and keyboard. This isolated the piano for crash testing. |
| `piano-key-test_5.apk` | Reduced the fingertip collision shapes and centered them on the fingertips so adjacent keys were less likely to trigger together. The scene check verified seven keys and two fingertip spheres narrower than the gap. |
| `piano-key-test_6.apk` | Updated the key interaction and keyboard layout scripts. Made the keys white at rest with green press feedback, adjusted spacing, and worked on preventing a second note as the finger lifts. |
| `piano-key-test_7.apk` | Added the first guided lesson, Mary Had a Little Lamb. A correct note turns green and advances the sequence. A wrong note turns red and keeps the current target. Added the lesson display and note labels during this stage. |
| `piano-key-test_8.apk` | Revised the key scene and label setup. Continued integrating the note names and lesson prompt with the generated keyboard. |
| `piano-key-test_9.apk` | Refined placement in VR. Turned the note labels up toward the player, centered and tilted the lesson prompt above the keys, and lowered the keyboard to about 27 cm below the camera in the scene. The label and placement checks passed. |
| `piano-key-test_10.apk` | Put 14 white keys in one continuous row from C4 to B5. Added octave numbers to distinguish the low and high notes. The upper octave played at double the pitch, and the lesson checked the exact octave as well as the note letter. |
| `piano-key-test_11.apk` | Changed to a shorter, centered 12-key range from G3 to D5, with three notes on each side of C4–A4. Moved song data into its own script and added a difficulty and song menu. Easy included Mary Had a Little Lamb, Hot Cross Buns, and Ode to Joy. Medium included Twinkle, Twinkle, Little Star and London Bridge Is Falling Down. |
| `piano-key-test_12.apk` | Added particle feedback to the reusable key scene and triggered it from the key script when a note played. Tuned the effect toward a luminous burst at the key. |
| `piano-key-test_13.apk` | Added the Moon backdrop, with cratered terrain and Earth visible in the sky. Used a Godot sky shader to adapt the panorama and composite Earth. Also revised the key effect. |
| `piano-key-test_14.apk` | Added looping space ambience and a win sound triggered when the player completes a lesson. Continued tuning the key effects. |
| `piano-key-test_15.apk` | Added a separate lesson celebration script and particle effects for completing a song. Simplified the finale so the completion logic can trigger a single celebration that plays alongside the win sound. |
| `Moon-Piano.apk` | Renamed the Godot project and Quest library label from Godó Hands to Moon Piano. Kept the installed app’s package ID and installed the new APK as an update on the Quest 1. |

## Other saved APKs

| APK | Build notes |
| --- | --- |
| `XR-Piano-before-quest-fix.apk` | Earlier standalone prototype. It already contained a hand-tracked one-octave piano, note playback, particle feedback, and a Mary Had a Little Lamb lesson. The manifest listed multiple Quest models. |
| `XR-Piano-Quest1.apk` | Quest 1 compatibility export of the standalone prototype. The supported-device setting was narrowed to the original Quest, and the build subsequently launched on the headset. The saved `XR-Piano-Quest1-fixed.apk` is a byte-for-byte copy of this APK. |
| `C-Key-Quest-Test.apk` | Separate one-key test built from the Godó Hands assignment project. Its purpose was to verify the whole input path on the Quest. Touching C with a tracked fingertip changed the key’s colour and played the note. |

## Asset credits

- Starter project and hand-tracking scene by Bryan Duggan. [XR26 course repository](https://github.com/skooter500/xr26)
- Cratered terrain panorama by Screaming Brain Studios, CC0. [Planet Surface Skyboxes](https://opengameart.org/node/176092)
- Earth image from NASA’s Apollo 17 Blue Marble, public domain in the United States. [Blue Marble transparent](https://commons.wikimedia.org/wiki/File:Blue_Marble_transparent.png)
- Space ambience by yd, CC0. [Observing the Star](https://opengameart.org/content/another-space-background-track)
- Lesson completion sound by Listener, CC0. [Win sound effect](https://opengameart.org/content/win-sound-effect)
