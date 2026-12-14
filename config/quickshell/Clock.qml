import QtQuick

Row {
  spacing: 8

  BarText { text: Qt.formatDateTime(Time.now, "HH:mm") }
  BarText { text: "~"; font.bold: true }
  BarText { text: Qt.formatDateTime(Time.now, "ddd dd MMM") }
}
