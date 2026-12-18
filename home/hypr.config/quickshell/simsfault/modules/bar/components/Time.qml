import Quickshell
import Quickshell.Io
import QtQuick
import "../../../services" as Service

Text {
    text: Service.Clockservice.time
}