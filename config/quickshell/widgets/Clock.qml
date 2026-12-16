import QtQuick
import qs.core
import qs.components

Row {
  spacing: 10

  BarText { text: " " + Qt.formatDateTime(Time.now, "HH:mm") }
  BarText { text: "~" }
  BarText { text: " " + Qt.formatDateTime(Time.now, "dd/MM/yyyy") }
}
