import Quickshell.Services.Pipewire
import QtQuick
import qs.core
import qs.components

Row {
  id: root
  spacing: 8

  readonly property var sink: Pipewire.defaultAudioSink
  readonly property var audio: sink ? sink.audio : null
  readonly property bool muted: audio ? audio.muted : false
  readonly property int percent: audio ? Math.round(audio.volume * 100) : 0
  readonly property color tone: muted ? Theme.red : Theme.fg

  PwObjectTracker { objects: [root.sink] }

  BarText { text: root.muted ? "" : ""; color: root.tone }
  BarText { text: root.muted ? "Mute" : root.percent + "%"; color: root.tone }
}

