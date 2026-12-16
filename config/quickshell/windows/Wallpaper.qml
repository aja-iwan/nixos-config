import Quickshell
import Quickshell.Wayland
import QtQuick
import qs.core

Variants {
  model: Quickshell.screens

  PanelWindow {
    required property var modelData
    screen: modelData

    WlrLayershell.layer: WlrLayer.Background
    WlrLayershell.namespace: "qs-wallpaper"
    exclusionMode: ExclusionMode.Ignore

    anchors {
      top: true
      bottom: true
      left: true
      right: true
    }
    color: Theme.bg

    Image {
      anchors.fill: parent
      source: "file://" + Theme.wallpaper
      fillMode: Image.PreserveAspectCrop
      asynchronous: true
      mipmap: true
    }
  }
}
