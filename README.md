# Shadow Clash

Android 3D fighting game (Godot 4.7.2). This repo holds the builds and the game's source.

- Latest build: https://github.com/boydairy700-cmyk/shadow-clash/releases/latest
- Source of truth for the game logic: `src/main.gd` (the whole game is one script, built at runtime).

## Why the source lives here

The project files used to exist only inside the build sandbox. When that sandbox was
recycled the source was gone and the only copy was the compiled bytecode inside a
released APK, so the next pass had to be reverse-engineered back out. Never again:
every change to the game goes into `src/main.gd` and gets pushed here in the same pass.

Assets (models, animations, textures, sounds, arenas) are not in git: they are ~350 MB
and they are recovered exactly from any release APK by the first build step below.

## Toolchain

| tool | version | where |
| --- | --- | --- |
| Godot | 4.7.2-stable linux | https://github.com/godotengine/godot/releases (not needed to build, only to run/test) |
| GDRE tools | 2.8.0-beta.2 linux | https://github.com/GDRETools/gdsdecomp/releases |
| JDK | 17 | Temurin |
| Android build-tools | 34.0.0 | `sdkmanager "build-tools;34.0.0"` |

GDScript bytecode revision of the engine: `4.5.0-stable (ebc36a7)`. Pass
`--bytecode=4.5.0-stable` to every GDRE compile/decompile call.

## Build from scratch

```bash
# 0. pick the APK you are building on top of (any release works as the asset source)
BASE=https://github.com/boydairy700-cmyk/shadow-clash/releases/download/v0.20.17/ShadowClash-0.20.17.apk
curl -L -o base.apk "$BASE"
mkdir -p assets && unzip -oq base.apk 'assets/*' && mv assets/assets/* assets/ && rmdir assets/assets

# 1. source -> bytecode
GDRE=gdre_tools.x86_64          # from GDRE_tools-v2.8.0-beta.2-linux.zip
$GDRE --headless --compile=src/main.gd --bytecode=4.5.0-stable --output=build
cp build/main.gdc assets/main.gdc

# 2. pack + patch the APK
$GDRE --headless --pck-create=assets --pck-version=2 --pck-engine-version=4.7.2 --output=game.pck   # optional, for local runs
python3 tools/patch_apk.py base.apk assets/main.gdc out.apk

# 3. align + sign (keystore password is in the vault, see below)
export JAVA_HOME=/path/to/jdk17; BT=$ANDROID_HOME/build-tools/34.0.0
$BT/zipalign -f -p 4 out.apk aligned.apk
$BT/apksigner sign --ks keystore.jks --ks-key-alias shadowclash --ks-pass file:pass.txt \
  --v1-signing-enabled true --v2-signing-enabled true --v3-signing-enabled true \
  --min-sdk-version 24 --out ShadowClash-X.Y.Z.apk aligned.apk
$BT/apksigner verify --print-certs ShadowClash-X.Y.Z.apk
```

`tools/patch_apk.py` replaces `assets/main.gdc` and bumps `versionName` in
`AndroidManifest.xml` (same-length string, so the binary XML stays valid).

## Decompiling the shipped script

```bash
$GDRE --headless --decompile="main.gdc" --bytecode=4.5.0-stable --output=src
```
The decompiler output is untyped in places; it compiles and runs, but prefer editing
`src/main.gd` directly from now on instead of round-tripping through an APK.

## Signing key

The 0.20.18 key was lost with the sandbox that made 0.20.17, so 0.20.18 onward is signed
with a new key (cert SHA-256 `b52806fabc80d2bf62e927bc698f990958cd3bfe7317a39615266c00ded742b6`).
It is backed up in the Instinct vault, split as:

- `Shadow Clash keystore part 1 of 3` .. `part 3 of 3` (base64 chunks of `keystore.jks`, concatenate in order)
- `Shadow Clash keystore password (alias shadowclash)`

Never commit the keystore or its password. Rebuild the file with:

```bash
cat part1 part2 part3 | base64 -d > keystore.jks
```

## Running it locally (test + capture)

```bash
xvfb-run -a -s "-screen 0 1280x720x24" godot --resolution 1280x720 --main-pack game.pck \
  --fixed-fps 60 --write-movie out.avi --quit-after 120 -- \
  --auto 9 --ch=ely,ely --fast --noai --sep=1.45 --mv=punch --cam=side --hitlog
```

Harness flags understood by `main.gd` (test only, no effect on normal play):

| flag | meaning |
| --- | --- |
| `--auto N` | start an AI vs AI fight in arena N |
| `--ch=a,b` | force both fighters |
| `--mv=NAME` | fire a move from the player after 2.2 s (0.5 s with `--fast`) |
| `--sep=M` | start the fighters M metres apart |
| `--noai` | freeze the opponent's AI |
| `--cam=side` | fixed side camera, for before/after comparison shots |
| `--hitlog` | print `HL frame fighter move animpos gap centreDist hp hit` every attack frame |

Arena 9 (RING) renders ~7x faster than the forest arenas under software GL, which is
why the capture commands use it.

## Release notes convention

Each release body is written in Arabic first (he reads Arabic), then a short English
line for whoever picks the repo up next.
