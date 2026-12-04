#!/usr/bin/env bash
set -u

if [ -z "${PYTHON:-}" ]; then
  if [ -x "$HOME/gitland/python_venv/bin/python" ]; then
    PYTHON="$HOME/gitland/python_venv/bin/python"
  else
    PYTHON="python3"
  fi
fi

## Kannada
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/kn/requestJsons/vyAsarAja-maTha.json --output-path feeds/kn/vyAsarAja-maTha.rss
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/kn/requestJsons/kumAra-vyAsa-bhArata.json --output-path feeds/kn/kumAra-vyAsa-bhArata.rss
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/kn/requestJsons/nAgusPodcasts.json --output-path feeds/kn/nAgusPodcasts.rss

## Sanskrit
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/sa/requestJsons/tailanga-saMskRta-bhAratI.json --output-path feeds/sa/tailanga-saMskRta-bhAratI.rss
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/sa/requestJsons/daxiNa-karNATaka-saMskRta-bhAratI.json --output-path feeds/sa/daxiNa-karNATaka-saMskRta-bhAratI.rss
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/sa/requestJsons/USA-saMskRta-bhAratI.json --output-path feeds/sa/USA-saMskRta-bhAratI.rss
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/sa/requestJsons/nyAya-shAstra-vidyAdharI.json --output-path feeds/sa/nyAya-shAstra-vidyAdharI.rss
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/sa/requestJsons/vyakti-charitram.json --output-path feeds/sa/vyakti-charitram.rss
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/sa/requestJsons/navya-nyAya-pAThaH-ALvArtaH.json --output-path feeds/sa/navya-nyAya-pAThaH-ALvArtaH.rss
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/en/requestJsons/hindu-sanskrit-lectures-yt-vv.json --output-path feeds/en/hindu-sanskrit-lectures-yt-vv.rss

## English
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/en/requestJsons/SardarPatelLectures.json --output-path feeds/en/sardar-patel-lectures.rss
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/en/requestJsons/royal-inst-yt-talks.json --output-path feeds/en/royal-inst-yt-talks.rss

## Tamil
"$PYTHON" -m audio_curation.podcast_rss --request-json-path feeds/ta/requestJsons/Sribhashya-of-Sri-Ramanuja-taught-by-M-A-Alwar.json --output-path feeds/ta/Sribhashya-of-Sri-Ramanuja-taught-by-M-A-Alwar.rss
