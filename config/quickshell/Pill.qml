import QtQuick

Rectangle {
  id: root

  default property alias content: row.data

  property bool hoverable: true
  readonly property bool hovered: hover.hovered

  implicitHeight: Theme.barHeight
  implicitWidth: row.implicitWidth + Theme.pillPad * 2
  radius: hovered ? Theme.pillHover : Theme.pillRadius
  color: Theme.pillBg

  Behavior on radius { NumberAnimation { duration: Theme.animMs } }

  HoverHandler {
    id: hover
    enabled: root.hoverable
  }

  Row {
    id: row
    anchors.centerIn: parent
    spacing: 10
  }
}
