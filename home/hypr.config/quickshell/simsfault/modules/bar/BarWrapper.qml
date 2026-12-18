import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland

Scope {
    Variants {
        model: Quickshell.screens

        PanelWindow {
            id: window

            property var modelData

            screen: modelData
            anchors {
                top: true
                left: true
                right: true
            }

            implicitHeight: 50
            color: "transparent"

            // Fixed exclusive zone: only the bar strip reserves space
            //exclusiveZone: config.bar.height

            Loader {
                id: barLoader
                anchors.fill: parent
                source: "Bar.qml"

                onStatusChanged: {
                    if (status === Loader.Ready) {
                        item.screen = Qt.binding(() => modelData);
                        item.barWindow = Qt.binding(() => window)
                    }
                }
            }
        }
    }
}
