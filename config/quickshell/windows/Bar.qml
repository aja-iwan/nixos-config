import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import QtQuick
import qs.core
import qs.components
import qs.widgets
import qs.menus

Variants {
  model: Quickshell.screens

  PanelWindow {
    id: bar
    required property var modelData
    screen: modelData
    WlrLayershell.namespace: "qs-bar"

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

    WlrLayershell.keyboardFocus: openPanel !== ""
    ? WlrKeyboardFocus.OnDemand
    : WlrKeyboardFocus.None

    property string openPanel: "" // "", "left", "center", atau "right"
    onOpenPanelChanged: if (openPanel !== "") keys.forceActiveFocus()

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

    Item {
      id: keys
      anchors.fill: parent
      focus: true
      Keys.onEscapePressed: bar.openPanel = ""
    }

    Pill {
      id: leftPill
      anchors.left: parent.left
      anchors.top: parent.top
      expanded: bar.openPanel === "left"
      onClicked: bar.toggle("left")

      menu: Component { System {} }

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
