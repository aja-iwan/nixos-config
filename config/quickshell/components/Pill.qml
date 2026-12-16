import QtQuick
import qs.core

Rectangle {
  id: root

  default property alias content: row.data

  property bool expanded: false
  property bool expandable: true
  property bool hoverable: true
  property int menuWidth: 350
  property int menuHeight: 500
  property Component menu: null
  signal clicked()

  readonly property bool hovered: hover.hovered
  readonly property int closedWidth: row.implicitWidth + Theme.pillPad * 2

  implicitWidth: expanded ? Math.max(closedWidth, menuWidth) : closedWidth
  implicitHeight: expanded ? Theme.barHeight + menuHeight : Theme.barHeight
  radius: expanded ? Theme.menuRadius : hovered ? Theme.pillHover : Theme.pillRadius
  color: Theme.pillBg
  clip: true
  z: expanded ? 10 : 0

  Behavior on implicitWidth  { NumberAnimation { duration: Theme.animMs; easing.type: Easing.OutCubic } }
  Behavior on implicitHeight { NumberAnimation { duration: Theme.animMs; easing.type: Easing.OutCubic } }
  Behavior on radius         { NumberAnimation { duration: Theme.animMs } }

  HoverHandler {
    id: hover
    enabled: root.hoverable
  }

  Item {
    id: header
    width: parent.width
    height: Theme.barHeight

    MouseArea {
      anchors.fill: parent
      enabled: root.expandable
      onClicked: root.clicked()
    }

    Row {
      id: row
      anchors.centerIn: parent
      spacing: 12
    }
  }

  Loader {
    anchors.top: header.bottom
    anchors.horizontalCenter: parent.horizontalCenter
    width: root.menuWidth - Theme.pillPad * 2
    height: root.menuHeight - Theme.pillPad

    sourceComponent: root.menu
    opacity: root.expanded ? 1 : 0
    visible: opacity > 0

    Behavior on opacity { NumberAnimation { duration: Theme.animMs } }
  }
}
