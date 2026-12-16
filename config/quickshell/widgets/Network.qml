import Quickshell.Io
import QtQuick
import qs.core
import qs.components

Row {
  id: root
  spacing: 8

  property string kind: "none"
  property string name: ""

  readonly property string icon: kind === "wifi" ? "" : kind === "ethernet" ? "" : "󰀝"
  readonly property color tone: kind === "none" ? Theme.red : Theme.fg

  function parse(out) {
    let k = "none"
    let n = ""

    for (const line of out.trim().split("\n")) {
      const p = line.split(":")
      if (p[1] !== "connected") continue

      if (p[0] === "wifi") {
        k = "wifi"
        n = p.slice(2).join(":")
        break
      }
      if (p[0] === "ethernet" && k === "none") {
        k = "ethernet"
        n = p.slice(2).join(":")
      }
    }

    kind = k
    name = n
  }

  Process {
    id: proc
    command: ["nmcli", "-t", "-f", "TYPE,STATE,CONNECTION", "device"]

    stdout: StdioCollector {
      onStreamFinished: root.parse(this.text)
    }
  }

  Timer {
    interval: 3000
    running: true
    repeat: true
    triggeredOnStart: true
    onTriggered: proc.running = true
  }

  BarText { text: root.icon; color: root.tone }
  BarText {
    text: root.kind === "none" ? "Off" : root.name
    color: root.tone
    width: Math.min(implicitWidth, 80)
    elide: Text.ElideRight
  }
}
