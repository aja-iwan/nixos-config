import Quickshell
import Quickshell.Io
import Quickshell.Hyprland
import Quickshell.Services.Pipewire
import Quickshell.Services.UPower
import QtQuick
import QtQuick.Layouts

Scope {
  // ---- Palet warna ----
  readonly property color fg: "#cdd6f4"
  readonly property color bg: "#1e1e2e"

  readonly property color black:   "#45475a"
  readonly property color red:     "#f38ba8"
  readonly property color green:   "#a6e3a1"
  readonly property color yellow:  "#f9e2af"
  readonly property color blue:    "#89b4fa"
  readonly property color magenta: "#f5c2e7"
  readonly property color cyan:    "#94e2d5"
  readonly property color white:   "#bac2de"

  readonly property color pillBg: Qt.alpha(bg, 0.90)   // 0 = tembus, 1 = solid

  // ---- Bentuk ----
  readonly property int barHeight:  34
  readonly property int gap:        4    // jarak bar ke tepi layar
  readonly property int pillRadius: 18
  readonly property int pillPad:    12   // ruang kiri-kanan di dalam tiap bagian

  // ---- Font ----
  readonly property string fontFamily:    "JetBrainsMono Nerd Font"
  readonly property int    fontSize:      14   // jam, network, volume, baterai
  readonly property int    fontSizeSmall: 12   // angka workspace

  SystemClock {
    id: clock
    precision: SystemClock.Minutes
  }

  PwObjectTracker {
    objects: [Pipewire.defaultAudioSink]
  }

  // ---- Network ----
  readonly property string netOff: "󰀝 Off"
  property string netText: netOff
  property string netPending: netOff
  property bool netWifi: false

  Process {
    id: netProc
    command: ["nmcli", "-t", "-f", "TYPE,STATE,CONNECTION", "device"]
    stdout: SplitParser {
      onRead: line => {
        const p = line.split(":")
        if (p[1] !== "connected") return
        const name = p.slice(2).join(":")
        if (p[0] === "wifi") {
          netPending = "  " + name
          netWifi = true
        } else if (p[0] === "ethernet" && !netWifi) {
          netPending = "  " + name
        }
      }
    }
    onExited: netText = netPending
  }

  Timer {
    interval: 2000
    running: true
    repeat: true
    triggeredOnStart: true
    onTriggered: {
      netPending = netOff 
      netWifi = false
      netProc.running = true
    }
  }

  Variants {
    model: Quickshell.screens

    PanelWindow {
      required property var modelData
      screen: modelData

      anchors {
        top: true
        left: true
        right: true
      }
      margins {
        top: gap
        left: gap
        right: gap
      }
      implicitHeight: barHeight
      color: "transparent"      // jendela transparan, hanya 3 bagian yang terlihat

      // ===== Kiri: jam =====
      Rectangle {
        anchors.left: parent.left
        height: parent.height
        width: clockText.implicitWidth + pillPad * 2
        radius: pillRadius
        color: pillBg

        Text {
          id: clockText
          anchors.centerIn: parent
          text: " " + Qt.formatDateTime(clock.date, "HH:mm") + " • " + " " + Qt.formatDateTime(clock.date, "dd/MM")
          color: fg
          font.family: fontFamily
          font.pixelSize: fontSize
        }
      }

      // ===== Tengah: workspace =====
      Rectangle {
        anchors.centerIn: parent
        height: parent.height
        width: wsRow.implicitWidth + pillPad * 2
        radius: pillRadius
        color: pillBg

        RowLayout {
          id: wsRow
          anchors.centerIn: parent
          spacing: 6

          Repeater {
            model: Hyprland.workspaces

            Rectangle {
              required property var modelData
              visible: modelData.id > 0
              implicitWidth: 26
              implicitHeight: 22
              radius: 16
              color: modelData.focused ? blue : "transparent"
              border.width: 1
              border.color: modelData.focused ? blue : black

              Text {
                anchors.centerIn: parent
                text: modelData.id
                color: modelData.focused ? bg : fg
                font.family: fontFamily
                font.pixelSize: fontSize
                font.bold: true
              }

              MouseArea {
                anchors.fill: parent
                onClicked: modelData.activate()
              }
            }
          }
        }
      }

      // ===== Kanan: status =====
      Rectangle {
        anchors.right: parent.right
        height: parent.height
        width: statusRow.implicitWidth + pillPad * 2
        radius: pillRadius
        color: pillBg

        RowLayout {
          id: statusRow
          anchors.centerIn: parent
          spacing: 14

          // Network
          Text {
            text: netText
            color: netText === netOff ? red : fg
            font.family: fontFamily
            font.pixelSize: fontSize
          }

          // Volume
          Text {
            property var audio: Pipewire.defaultAudioSink?.audio
            text: audio
            ? (audio.muted ? "  Mute" : "  " + Math.round(audio.volume * 100) + "%")
            : "  --"
            color: audio?.muted ? red : fg
            font.family: fontFamily
            font.pixelSize: fontSize

            MouseArea {
              anchors.fill: parent
              onClicked: if (parent.audio) parent.audio.muted = !parent.audio.muted
              onWheel: wheel => {
                if (!parent.audio) return
                const step = wheel.angleDelta.y > 0 ? 0.05 : -0.05
                parent.audio.volume = Math.max(0, Math.min(1, parent.audio.volume + step))
              }
            }
          }

          // Baterai
          Text {
            readonly property var dev: UPower.displayDevice
            readonly property bool isCharging: dev.state === UPowerDeviceState.Charging 
            || dev.state === UPowerDeviceState.FullyCharged
            readonly property bool isLow: dev.percentage < 0.2
            readonly property string icon: isCharging ? "󰂄" : isLow ? "󰂃" : "󰁹"
            visible: dev.isLaptopBattery
            text: icon + " " + Math.round(dev.percentage * 100) + "%"
            color: isCharging ? green : isLow ? red : fg
            font.family: fontFamily
            font.pixelSize: fontSize
          }
        }
      }
    }
  }
}
