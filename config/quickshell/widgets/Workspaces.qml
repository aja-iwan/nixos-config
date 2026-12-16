import Quickshell.Hyprland
import QtQuick
import qs.core
import qs.components

Row {
  spacing: 6

  Repeater {
    model: Hyprland.workspaces

    Rectangle {
      id: ws
      required property var modelData

      visible: modelData.id > 0
      implicitWidth: 26
      implicitHeight: 24
      radius: modelData.focused ? 6 : hover.hovered ? 8 : 12
      color: modelData.focused ? Theme.blue : Theme.black

      Behavior on radius { NumberAnimation { duration: Theme.animMs } }
      Behavior on color  { ColorAnimation { duration: Theme.animMs } }

      HoverHandler { id: hover }

      BarText {
        anchors.centerIn: parent
        text: modelData.id
        color: modelData.focused ? Theme.bg : Theme.fg
        font.bold: true
      }

      MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: modelData.activate()
      }
    }
  }
}
