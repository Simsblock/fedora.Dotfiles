import Quickshell
import Quickshell.Io // for Process
import QtQuick
import "./modules/bar/" as Bar


ShellRoot {
    id: root

    Loader {
        id: barLoader
        source: "modules/bar/BarWrapper.qml"
    }
}
