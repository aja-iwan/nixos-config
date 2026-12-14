import Quickshell
import Quickshell.Hyprland
import QtQuick

ShellRoot {
  Variants {
    model: Quickshell.screens

    PanelWindow {
      id: bar
      required property var modelData
      screen: modelData

      anchors {
        top: true
        left: true
        right: true
      }
      margins {
        top: Theme.gap
        left: Theme.gap
        right: Theme.gap
      }

      implicitHeight: Theme.barHeight + Theme.menuMaxHeight
      exclusiveZone: Theme.barHeight
      color: "transparent"

      property string openPanel: ""      // "", "left", "center", atau "right"

      function toggle(name) {
        openPanel = openPanel === name ? "" : name
      }

      HyprlandFocusGrab {
        windows: [bar]
        active: bar.openPanel !== ""
        onCleared: bar.openPanel = ""
      }

      mask: Region {
        Region { item: leftPill }
        Region { item: centerPill }
        Region { item: rightPill }
      }

      Pill {
        id: leftPill
        anchors.left: parent.left
        anchors.top: parent.top
        expanded: bar.openPanel === "left"
        onClicked: bar.toggle("left")

        menu: Component {
          Column {
            spacing: 8
            BarText { text: "Menu kiri"; font.bold: true }
            BarText { text: "Isi menu ditaruh di sini"; color: Theme.white }
          }
        }

        Clock {}
      }

      Pill {
        id: centerPill
        expandable: false
        hoverable: false
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top
        expanded: bar.openPanel === "center"
        onClicked: bar.toggle("center")

        Workspaces {}
      }

      Pill {
        id: rightPill
        anchors.right: parent.right
        anchors.top: parent.top
        expanded: bar.openPanel === "right"
        onClicked: bar.toggle("right")

        Network {}
        Volume {}
        Battery {}
      }
    }
  }
}
