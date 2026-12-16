import QtQuick
import qs.core

Item {
  id: root

  property string label: ""
  property string valueText: ""
  property real value: 0
  property color tone: Theme.blue

  readonly property int pad: 12

  implicitHeight: 30 + pad * 2

  Rectangle {
    anchors.fill: parent
    radius: 8
    color: Theme.bg
  }

  Item {
    anchors.fill: parent
    anchors.margins: root.pad

    BarText {
      text: root.label
      anchors.left: parent.left
      anchors.top: parent.top
    }

    BarText {
      text: root.valueText
      anchors.right: parent.right
      anchors.top: parent.top
    }

    Rectangle {
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.bottom: parent.bottom
      height: 6
      radius: 3
      color: Theme.black

      Rectangle {
        width: parent.width * Math.max(0, Math.min(1, root.value))
        height: parent.height
        radius: parent.radius
        color: root.tone

        Behavior on width {
          NumberAnimation { duration: Theme.animMs * 2; easing.type: Easing.OutCubic }
        }
      }
    }
  }
}
