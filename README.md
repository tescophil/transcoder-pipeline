# Transcoder Pipeline for Home Assistant

A Home Assistant app (add-on) with a web dashboard that scans your media folders, transcodes video to MP4 with FFmpeg (Intel Quick Sync supported, with VAAPI and CPU fallbacks), and tells Jellyfin, Sonarr and Radarr about the changed files.

[![Add this repository to your Home Assistant.](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2Ftescophil%2Ftranscoder-pipeline)

## Screenshots

The dashboard in the dark theme, and in the light theme (Settings can also make it follow Home Assistant's theme):

![Transcoder Pipeline dashboard, dark theme](docs/screenshots/dashboard-dark.png)

![Transcoder Pipeline dashboard, light theme](docs/screenshots/dashboard-light.png)

## Install

1. In Home Assistant go to **Settings > Apps > Install app** (older releases: **Add-ons > Add-on store**).
2. Open the three-dot menu, choose **Repositories** and add `https://github.com/tescophil/transcoder-pipeline` (or use the button above).
3. Find **Transcoder Pipeline** in the list, install it, and follow [the app documentation](transcoder_pipeline/DOCS.md).

## Features

- Opens inside Home Assistant (ingress), light/dark/follow-Home-Assistant theme, mobile layout
- Intel Quick Sync (QSV) with automatic fallback to VAAPI and software encoding
- Ten codec presets, MP4 compliance checks against your current settings
- Optional skip of MP4 files that would not shrink enough (estimated from sample clips)
- Jellyfin per-file rescans, Sonarr/Radarr webhook intake and rescans after transcoding
- Jellyfin Live TV recordings (`.ts`) can be queued automatically with a small post-processing script
- Optional automatic subtitles: after each transcode the app asks the [Whisper Subs](https://github.com/tescophil/whisper-subs) plugin in Jellyfin to generate them
- Originals are only replaced after the new file has been verified with ffprobe

See [DOCS.md](transcoder_pipeline/DOCS.md) for setup and [CHANGELOG.md](transcoder_pipeline/CHANGELOG.md) for versions.

## Subtitles with Whisper Subs (optional)

The app can request subtitles for every file it transcodes from the **Whisper Subs** plugin for Jellyfin: [github.com/tescophil/whisper-subs](https://github.com/tescophil/whisper-subs). Install the plugin in Jellyfin first (version 4.18.0.127 or newer, which adds the request the app uses), then in the app open **Settings > Subtitles** and tick *Automatically request subtitles after a file has been transcoded*.

After a file has been transcoded and verified, and the app has told Jellyfin about it, the app sends the plugin the file's path. It uses the Jellyfin address and API key you already entered on the Jellyfin tab. See [DOCS.md](transcoder_pipeline/DOCS.md) for the options.

## Jellyfin Live TV recordings (optional)

Jellyfin can run a script when a recording finishes. The app gives you a ready-made one (Settings > Jellyfin, with your webhook token and address already filled in; a blank copy is in [`scripts/jellyfin-recording-hook.sh`](scripts/jellyfin-recording-hook.sh)) that queues the recording. The `.ts` file is converted to MP4, Jellyfin is told about the new file, and subtitles are requested if you use Whisper Subs. See [DOCS.md](transcoder_pipeline/DOCS.md), section 9, for the steps.

## Licence

MIT. See [LICENSE](LICENSE).
