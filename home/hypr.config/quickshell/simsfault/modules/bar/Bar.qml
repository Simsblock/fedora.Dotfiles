import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland

import "components" as BarComponents
//import "../../components" as Components
import "../../services" as Services

Item {
    id: root

    property var screen
    property var barWindow

    Item {
        id: barContainer
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.leftMargin: 11
        anchors.rightMargin: 11
        anchors.topMargin: 11
        height: config.bar.height - 2

        BarComponents.Workspaces { }
        BarComponents.Center { }
        BarComponents.MiscTray { }

    }
}
