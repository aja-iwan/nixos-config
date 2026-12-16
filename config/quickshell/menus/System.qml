import Quickshell.Io
import QtQuick.Layouts
import QtQuick
import qs.core
import qs.components

Column {
  id: root
  spacing: 12

  property real cpu: 0
  property real lastTotal: 0
  property real lastIdle: 0

  property real memTotal: 0
  property real memUsed: 0
  readonly property real mem: memTotal > 0 ? memUsed / memTotal : 0

  property real rxLast: 0
  property real timeLast: 0
  property real down: 0
  property real downMax: 2.5 * 1048576

  function level(v) {
    return v > 0.8 ? Theme.red : Theme.blue
  }

  function parseCpu(text) {
    const f = text.split("\n")[0].trim().split(/\s+/).slice(1).map(Number)
    const idle = f[3] + f[4]
    const total = f.slice(0, 8).reduce((a, b) => a + b, 0)

    const dTotal = total - lastTotal
    const dIdle = idle - lastIdle
    if (lastTotal > 0 && dTotal > 0)
      cpu = 1 - dIdle / dTotal

    lastTotal = total
    lastIdle = idle
  }

  function parseMem(text) {
    const get = key => {
      const m = text.match(new RegExp(key + ":\\s+(\\d+)"))
      return m ? Number(m[1]) : 0
    }
    memTotal = get("MemTotal")
    memUsed = memTotal - get("MemAvailable")
  }

  function gb(kb) {
    return (kb / 1048576).toFixed(1)
  }

  function parseNet(text) {
    let rx = 0

    for (const line of text.split("\n").slice(2)) {
      const parts = line.split(":")
      if (parts.length < 2) continue

      const name = parts[0].trim()
      if (name === "lo" || /^(veth|docker|br-|virbr)/.test(name)) continue

      rx += Number(parts[1].trim().split(/\s+/)[0])
    }

    const now = Date.now()
    if (rxLast > 0 && now > timeLast)
      down = Math.max(0, (rx - rxLast) / ((now - timeLast) / 1000))

    rxLast = rx
    timeLast = now
  }

  function speed(bps) {
    if (bps >= 1048576) return (bps / 1048576).toFixed(1) + " MB/s"
    if (bps >= 1024)    return Math.round(bps / 1024) + " KB/s"
    return Math.round(bps) + " B/s"
  }

  FileView {
    id: statFile
    path: "/proc/stat"
    onLoaded: root.parseCpu(text())
  }

  FileView {
    id: memFile
    path: "/proc/meminfo"
    onLoaded: root.parseMem(text())
  }

  FileView {
    id: netFile
    path: "/proc/net/dev"
    onLoaded: root.parseNet(text())
  }

  Timer {
    interval: 2000
    running: true
    repeat: true
    triggeredOnStart: true
    onTriggered: { statFile.reload(); memFile.reload(); netFile.reload() }
  }

  BarText {
    text: "System"
    font.bold: true
    anchors.horizontalCenter: parent.horizontalCenter
  }

  RowLayout {
    width: parent.width
    spacing: 12

    StatRow {
      Layout.fillWidth: true
      width: parent.width
      label: " CPU"
      value: root.cpu
      valueText: Math.round(root.cpu * 100) + "%"
      tone: root.level(root.cpu)
    }

    StatRow {
      Layout.fillWidth: true
      width: parent.width
      label: " MEM"
      value: root.mem
      valueText: root.gb(root.memUsed) + " GB"
      tone: root.level(root.mem)
    }
  }

  StatRow {
    width: parent.width
    label: " Download"
    value: Math.min(1, root.down / root.downMax)
    valueText: root.speed(root.down)
    tone: Theme.cyan
  }
}
