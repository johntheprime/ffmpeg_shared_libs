# ffmpeg_shared_libs
build ffmpeg shared libs for android with github actions

# Usage
The built dynamic linked libraries is for android to link.

## Download

Each FFmpeg version is published as:

- GitHub Release: `ffmpeg-android-libs-<version>` (e.g. `ffmpeg-android-libs-9.1`) with asset `ffmpeg_android_shared_libs-<version>.tar.bz2`
- Branch: `build/ffmpeg-<version>` (e.g. `build/ffmpeg-9.1`)

Current versions are listed in `ffmpeg_versions.txt` (one per line, latest point release per tracked major: currently 7.1.6, 8.1.4, 9.1). `ffmpeg_version.txt` records the latest version.

## Manual publish

Run the "build android shared libs for ffmpeg" workflow via `workflow_dispatch` (Actions tab, or `gh workflow run build_so.yml`). Leave the `versions` input empty to build all versions from `ffmpeg_versions.txt`, or pass a single version (e.g. `9.1`).

## Monthly auto-update

The `monthly ffmpeg version check` workflow runs on the 1st of each month (09:00 UTC) and on manual dispatch. It runs `scripts/check_ffmpeg_versions.sh` to compare `ffmpeg_versions.txt` against https://ffmpeg.org/releases/ and commits updates. A push to `main` with updated versions then triggers the build workflow.

## Local build

Updates to the `ffmpeg-android-maker` submodule are used as-is. The main build script accepts a tar version, e.g.:

```bash
./ffmpeg-android-maker/ffmpeg-android-maker.sh --source-tar=9.1
```

# Contributions
Contributions are welcome!

# Credits
This project is based on this wonderful script project: https://github.com/Javernaut/ffmpeg-android-maker
