import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland

import "../../../components/effects"

Rectangle {
    id: root

    property int workspaceId: 1
    property bool isFocused: false
    property bool isActive: false

    implicitWidth: (isFocused) ? 28 : (isActive) ? 10 : 6 

    implicitHeight: {
        if (isActive)
            return 10;
        return 6;  // Consistent height for non-active
    }

    color: (isFocused) ? "#cba6f7" : (isActive) ? "green" : "#6c7086"
    border.color: "black"

    border.width: 0.5
    radius: height / 2

    // Smooth material animations
    Behavior on implicitWidth {
        NumberAnimation {
            duration: Material3Anim.medium2
            easing.bezierCurve: Material3Anim.emphasizedDecelerate
        }
    }
    
    Behavior on implicitHeight {
        NumberAnimation {
            duration: Material3Anim.medium2
            easing.bezierCurve: Material3Anim.emphasizedDecelerate
        }
    }
    
    Behavior on color {
        ColorAnimation {
            duration: Material3Anim.short4
            easing.bezierCurve: Material3Anim.standard
        }
    }
    
    Behavior on opacity {
        NumberAnimation {
            duration: Material3Anim.short4
            easing.bezierCurve: Material3Anim.standard
        }
    }
    
    Behavior on scale {
        NumberAnimation {
            duration: Material3Anim.short2
            easing.bezierCurve: Material3Anim.standard
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        anchors.margins: -4
        enabled: true

        onClicked: Hyprland.dispatch("hl.dsp.focus({workspace =" + workspaceId + "})")

        onPressed: {
            root.scale = 0.85
        }
        
        onReleased: {
            root.scale = 1.0
        }
        
        onEntered: {
            if (!isActive) {
                root.scale = 1.2
            }
        }
        
        onExited: {
            root.scale = 1.0
        }
    }
}
