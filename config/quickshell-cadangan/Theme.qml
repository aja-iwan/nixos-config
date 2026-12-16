pragma Singleton

import Quickshell
import QtQuick

Singleton {
  // ---- Wallpaper ----
  readonly property string wallpaper: Quickshell.env("HOME") + "/nixos/wallpapers/light.jpg"

  // ---- Warna ----
  readonly property color fg:      "#cdd6f4"
  readonly property color bg:      "#1e1e2e"
  readonly property color white:   "#bac2de"
  readonly property color whiteB:  "#a6adc8"
  readonly property color black:   "#45475a"
  readonly property color blackB:  "#585b70"
  readonly property color red:     "#f38ba8"
  readonly property color yellow:  "#f9e2af"
  readonly property color green:   "#a6e3a1"
  readonly property color blue:    "#89b4fa"
  readonly property color cyan:    "#94e2d5"
  readonly property color magenta: "#f5c2e7"

  readonly property color pillBg: Qt.alpha(bg, 0.8)   // 0 = tembus, 1 = solid

  // ---- Bentuk ----
  readonly property int barHeight:  40
  readonly property int gap:        4
  readonly property int pillRadius: barHeight / 2
  readonly property int pillHover:  8
  readonly property int pillPad:    14

  // ---- Menu ----
  readonly property int menuRadius:    12
  readonly property int menuMaxHeight: 640

  // ---- Font ----
  readonly property string fontFamily: "JetBrainsMono Nerd Font"
  readonly property int    fontSize:   14

  // ---- Animasi ----
  readonly property int animMs: 100
}
