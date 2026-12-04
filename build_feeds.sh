#!/usr/bin/env bash
set -u

## Setup
mkdir -p auto-built-feeds
if [ -z "${PYTHON:-}" ]; then
  if [ -x "$HOME/gitland/python_venv/bin/python" ]; then
    PYTHON="$HOME/gitland/python_venv/bin/python"
  else
    PYTHON="python3"
  fi
fi

## Sanskrit

### Dormant
# "$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/sa/requestJsons/mahAbhArata-mUla-paThanam.json --output-path auto-built-feeds/sa/mahAbhArata-mUla-paThanam.rss

## Kannada
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/kn/requestJsons/melkote-scholars.json --output-path auto-built-feeds/kn/melkote-scholars.rss
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/kn/requestJsons/nArAyaNAchArya_mbh.json --output-path auto-built-feeds/kn/nArAyaNAchArya_mbh.rss

## English
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/en/requestJsons/bhaktAmRtam_YT.json --output-path auto-built-feeds/en/bhaktAmRtam_YT.rss

### Rare updates
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/en/requestJsons/SrijanFoundationTalks.json --output-path auto-built-feeds/en/SrijanFoundationTalks.rss
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/en/requestJsons/IndicTodayTalks.json --output-path auto-built-feeds/en/IndicTodayTalks.rss
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/en/requestJsons/IndicAcademyTalks.json --output-path auto-built-feeds/en/IndicAcademyTalks.rss

## Tamil
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/ta/requestJsons/rAmAnuja-dayA-audio.json --output-path auto-built-feeds/ta/rAmAnuja-dayA-audio.rss
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/ta/requestJsons/shrI-vaiShNavopanyAsAH.json --output-path auto-built-feeds/ta/shrI-vaiShNavopanyAsAH.rss
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/ta/requestJsons/stotra-pArAyaNa-kainkaryam-audio.json --output-path auto-built-feeds/ta/stotra-pArAyaNa-kainkaryam-audio.rss
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/ta/requestJsons/Noolaatti_YT.json --output-path auto-built-feeds/ta/Noolaatti_YT.rss
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/ta/requestJsons/DesikanAdiyar_YT.json --output-path auto-built-feeds/ta/DesikanAdiyar_YT.rss
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/ta/requestJsons/APN_YT.json --output-path auto-built-feeds/ta/APN_YT.rss
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/ta/requestJsons/pisvTalks.json --output-path auto-built-feeds/ta/pisvTalks.rss
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/ta/requestJsons/deshika-daily.json --output-path auto-built-feeds/ta/deshika-daily.rss
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/ta/requestJsons/nRsiMha-priya.json --output-path auto-built-feeds/ta/nRsiMha-priya.rss
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/ta/requestJsons/AchAryapAdukA_YT.json --output-path auto-built-feeds/ta/AchAryapAdukA_YT.rss
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/ta/requestJsons/sahasra-nAma_venkaTesh.json --output-path auto-built-feeds/ta/sahasra-nAma_venkaTesh.rss
