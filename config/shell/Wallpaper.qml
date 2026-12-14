import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import QtQuick
import Qt.labs.folderlistmodel

Scope {
  id: root

  // ---- Ubah sesuai kebutuhan ----
  readonly property string dir: Quickshell.env("HOME") + "/nixos/wallpapers/"
  readonly property string stateFile: Quickshell.env("HOME") + "/.local/state/qs-wallpaper"
  property int fadeMs: 600
  property string current: ""

  // Daftar gambar di folder wallpaper
  FolderListModel {
    id: files
    folder: "file://" + root.dir
    nameFilters: ["*.jpg", "*.jpeg", "*.png", "*.webp"]
    showDirs: false
    sortField: FolderListModel.Name
  }

  // Menyimpan pilihan terakhir agar bertahan setelah restart
  FileView {
    id: state
    path: root.stateFile
    onLoaded: root.current = text().trim()
  }

  // Jika belum ada pilihan, pakai gambar pertama di folder
  Connections {
    target: files
    function onCountChanged() {
      if (root.current === "" && files.count > 0)
      root.current = files.get(0, "filePath")
    }
  }

  function set(path) {
    current = path
    state.setText(path)
  }

  function next() {
    if (files.count === 0) return
    let idx = -1
    for (let i = 0; i < files.count; i++)
    if (files.get(i, "filePath") === current) { idx = i; break }
    set(files.get((idx + 1) % files.count, "filePath"))
  }

  // Kendali dari luar: qs ipc call wallpaper next
  IpcHandler {
    target: "wallpaper"
    function set(path: string): void { root.set(path) }
    function next(): void { root.next() }
  }

  // Satu jendela wallpaper per monitor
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
      color: "black"

      Item {
        id: view
        anchors.fill: parent

        property Image front: imgA          // gambar yang sedang di atas
        readonly property string wanted: root.current

        function toUrl(p) { return p !== "" ? "file://" + p : "" }

        // Muat wallpaper baru ke gambar yang sedang tersembunyi
        function start() {
          if (wanted === "") return
          const next = (front === imgA) ? imgB : imgA
          const u = toUrl(wanted)
          if (next.source.toString() === u && next.status === Image.Ready)
          reveal(next)
          else
          next.source = u
        }

        // Dipanggil saat gambar baru selesai dimuat
        function reveal(img) {
          if (img !== ((front === imgA) ? imgB : imgA)) return
          if (fade.running) fade.complete()

          if (front.source.toString() === "") {
            img.opacity = 1              // gambar pertama: tanpa transisi
          } else {
            img.opacity = 0
            fade.target = img
            fade.restart()
          }
          img.z = 1
          front.z = 0
          front = img
        }

        onWantedChanged: start()
        Component.onCompleted: start()

        NumberAnimation {
          id: fade
          property: "opacity"
          from: 0
          to: 1
          duration: root.fadeMs
          easing.type: Easing.InOutQuad
        }

        Image {
          id: imgA
          anchors.fill: parent
          fillMode: Image.PreserveAspectCrop
          asynchronous: true
          mipmap: true
          cache: false
          // sourceSize: sesuai pilihanmu sebelumnya (jika dipakai)
          onStatusChanged: if (status === Image.Ready) view.reveal(imgA)
        }

        Image {
          id: imgB
          anchors.fill: parent
          fillMode: Image.PreserveAspectCrop
          asynchronous: true
          mipmap: true
          cache: false
          // sourceSize: sesuai pilihanmu sebelumnya (jika dipakai)
          onStatusChanged: if (status === Image.Ready) view.reveal(imgB)
        }
      }
    }
  }
}
