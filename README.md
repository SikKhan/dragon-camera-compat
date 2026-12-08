# Dragon Camera Compat

A small client-side NeoForge compatibility mod for Book of Dragons and Leawind's Third Person. It temporarily bypasses Leawind while the player is riding a Book of Dragons dragon, so the dragon's mouse steering works. Leawind resumes after dismounting, without changing its saved settings.

## Compatibility

- Minecraft 1.21.1, NeoForge 21.1
- Book of Dragons 1.4.2
- Leawind's Third Person 2.3.0
- Java 21 or newer

The mod is required only on the client. The user confirmed the fix works in their modpack. Compatibility with other versions has not been verified.

## Installation

Install the dependencies, then place the compatibility JAR in your client instance's `mods` folder and restart Minecraft.

## Building on Windows

The build script uses Java 21+ and existing Minecraft/NeoForge/Mixin libraries from a Modrinth App installation. Pass the path to its `meta/libraries` directory if it differs from the default:

```powershell
./build.ps1 -LibrariesDir 'E:/Games/Minecraft/Modrinth/meta/libraries'
```

The output is `dist/dragon-camera-compat-1.0.0.jar`. Dependencies are not bundled.

## Credits

Works alongside [Book of Dragons](https://modrinth.com/mod/book-of-dragons) and [Leawind's Third Person](https://modrinth.com/mod/leawind-third-person). This project is independent of both authors. Its code and documentation were generated with AI assistance and tested by the user.
