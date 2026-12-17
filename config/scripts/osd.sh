#!/usr/bin/env bash
# Pemakaian:
#   osd.sh volume up|down|mute
#   osd.sh mic up|down|mute
#   osd.sh brightness up|down

ico_vol=" "
ico_vol_mute=" "
ico_vol_crit=" "
ico_mic="󰍬 "
ico_mic_mute="󰍭 "
ico_mic_crit="󰍯 "
ico_bright="󰃠 "

step=5
tag="x-dunst-stack-tag:osd"

audio_osd() {
  local icon="$1" icon_mute="$2" icon_crit="$3" target="$4" out vol bar urg text

  out=$(wpctl get-volume "$target") || return
  vol=$(awk '{printf "%d", $2 * 100 + 0.5}' <<<"$out")

  bar=$vol
  urg=normal
  text="${vol}%"

  if grep -q MUTED <<<"$out"; then
    bar=0
    urg=low
    text="Mute"
    icon=$icon_mute
  elif ((vol > 100)); then
    bar=100
    urg=critical
    icon=$icon_crit
  fi

  dunstify -a osd -u "$urg" -t 2000 -h "string:$tag" -h int:value:"$bar" "$icon $text"
}

case "$1" in
volume)
  case "$2" in
  up) wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ "${step}%+" ;;
  down) wpctl set-volume @DEFAULT_AUDIO_SINK@ "${step}%-" ;;
  mute) wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle ;;
  esac
  audio_osd "$ico_vol" "$ico_vol_mute" "$ico_vol_crit" @DEFAULT_AUDIO_SINK@
  ;;
mic)
  case "$2" in
  up) wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SOURCE@ "${step}%+" ;;
  down) wpctl set-volume @DEFAULT_AUDIO_SOURCE@ "${step}%-" ;;
  mute) wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle ;;
  esac
  audio_osd "$ico_mic" "$ico_mic_mute" "$ico_mic_crit" @DEFAULT_AUDIO_SOURCE@
  ;;
brightness)
  case "$2" in
  up) brightnessctl -n5 set "${step}%+" >/dev/null ;;
  down) brightnessctl -n5 set "${step}%-" >/dev/null ;;
  esac

  cur=$(brightnessctl get)
  max=$(brightnessctl max)
  pct=$((cur * 100 / max))

  dunstify -a osd -u normal -t 2000 -h "string:$tag" -h int:value:"$pct" "$ico_bright ${pct}%"
  ;;
esac
