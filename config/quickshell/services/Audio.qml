pragma Singleton

import Quickshell
import Quickshell.Services.Pipewire
import QtQuick

Singleton {
  readonly property var sink: Pipewire.defaultAudioSink
  readonly property var audio: sink ? sink.audio : null
  readonly property bool muted: audio ? audio.muted : false
  readonly property int percent: audio ? Math.round(audio.volume * 100) : 0

  PwObjectTracker { objects: [sink] }
}
