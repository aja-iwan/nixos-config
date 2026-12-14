import Quickshell
import QtQuick

ShellRoot {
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
        top: Theme.gap
        left: Theme.gap
        right: Theme.gap
      }
      implicitHeight: Theme.barHeight
      color: "transparent"

      Pill {
        anchors.left: parent.left
        height: parent.height

        Clock {}
      }

      Pill {
        hoverable: false
        anchors.centerIn: parent
        height: parent.height

        Workspaces {}
      }

      Pill {
        anchors.right: parent.right
        height: parent.height

        Network {}
        Volume {}
        Battery {}
      }
    }
  }
}
