#!/bin/sh
# The game target: builds, cooks and packages the project for the Wasm platform, as the image's user `ue` (Unreal refuses to run as root), then copies the staged build into $GAMERL_OUT. Unreal's derived data cache goes in DerivedDataCache/ and the user's home (its other caches) in Saved/gamerl-home/: both are in the .gitignore, which the platform keeps between builds of the game on the same worker, with Intermediate/ and Binaries/, so a later build compiles and cooks only what changed.
set -eu
project=$(ls /app/*.uproject | head -n 1)
home=/app/Saved/gamerl-home
runuser -u ue -- mkdir -p "$home" /app/DerivedDataCache
runuser -u ue -- env HOME="$home" UE-LocalDataCachePath=/app/DerivedDataCache /opt/unreal/Engine/Build/BatchFiles/RunUAT.sh BuildCookRun -project="$project" -platform=Wasm -clientconfig=Development -build -cook -stage -pak -iostore -package -unattended -utf8output
cp -R /app/Saved/StagedBuilds/Wasm/. "$GAMERL_OUT/"
