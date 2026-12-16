import Quickshell.Services.UPower
import QtQuick
import qs.core
import qs.components

Row {
  id: root
  spacing: 8

  readonly property var dev: UPower.displayDevice
  readonly property bool charging: dev.state === UPowerDeviceState.Charging
    || dev.state === UPowerDeviceState.FullyCharged
    || dev.state === UPowerDeviceState.PendingCharge
  readonly property bool low: dev.percentage < 0.2
  readonly property color tone: charging ? Theme.green : low ? Theme.red : Theme.fg

  visible: dev.isLaptopBattery

  BarText {
    text: root.charging ? "󰂄" : root.low ? "󰂃" : "󰁹"
    color: root.tone
  }

  BarText {
    text: Math.round(root.dev.percentage * 100) + "%"
    color: root.tone
  }
}
