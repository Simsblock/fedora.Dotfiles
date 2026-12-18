import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland

Item {
    id: root

    readonly property int focusWsId: Hyprland.focusedWorkspace.id
    readonly property var activeWsIds: activeWs()
    
    
    function activeWs(): var {
        const result = {};
        for (const ws of Hyprland.workspaces.values) {
            result[ws.id] = ws.active;
        }
        return result;
    }

    RowLayout {
        id: layout
        
        //anchors.centerIn: parent
        
        Repeater {
            id: workspaceRepeater
            model: Hyprland.workspaces.values

            delegate: Loader {
                required property int index // 0

                source: "Workspace.qml"
                asynchronous: false

                onLoaded: {
                    item.workspaceId = index + 1
                    item.isFocused = Qt.binding(() => root.focusWsId == item.workspaceId)
                    item.isActive = Qt.binding(() => root.activeWsIds[item.workspaceId] ?? false)
                }

            }
        }
    }
}