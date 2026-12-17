#!/usr/bin/env bash
# Pemakaian:
#   osd.sh volume up|down|mute
#   osd.sh mic up|down|mute
#   osd.sh brightness up|down

step=5
tag="x-dunst-stack-tag:osd"

audio_osd() {
  local label="$1" target="$2" out vol bar urg text

  out=$(wpctl get-volume "$target") || return
  vol=$(awk '{printf "%d", $2 * 100 + 0.5}' <<<"$out")

  bar=$vol
  urg=normal
  text="${vol}%"

  if grep -q MUTED <<<"$out"; then
    bar=0
    urg=low
    text="Mute"
  elif ((vol > 100)); then
    bar=100
    urg=critical
  fi

  dunstify -a osd -u "$urg" -t 2000 -h "string:$tag" -h int:value:"$bar" "$label" "$text"
}

case "$1" in
volume)
  case "$2" in
  up) wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ "${step}%+" ;;
  down) wpctl set-volume @DEFAULT_AUDIO_SINK@ "${step}%-" ;;
  mute) wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle ;;
  esac
  audio_osd "Volume" @DEFAULT_AUDIO_SINK@
  ;;
mic)
  case "$2" in
  up) wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SOURCE@ "${step}%+" ;;
  down) wpctl set-volume @DEFAULT_AUDIO_SOURCE@ "${step}%-" ;;
  mute) wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle ;;
  esac
  audio_osd "Microphone" @DEFAULT_AUDIO_SOURCE@
  ;;
brightness)
  case "$2" in
  up) brightnessctl -n5 set "${step}%+" >/dev/null ;;
  down) brightnessctl -n5 set "${step}%-" >/dev/null ;;
  esac

  cur=$(brightnessctl get)
  max=$(brightnessctl max)
  pct=$((cur * 100 / max))

  dunstify -a osd -u normal -t 2000 -h "string:$tag" -h int:value:"$pct" "Brightness" "${pct}%"
  ;;
esac
