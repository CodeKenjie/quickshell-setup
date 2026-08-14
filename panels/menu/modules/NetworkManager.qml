import QtQuick
import Quickshell.Networking
import "../../.."

Rectangle {
    id: wifi
    implicitHeight: Globals.netManager ? manager.implicitHeight : 0
    implicitWidth: manager.implicitWidth
    color: Globals.none

    Column {
        id: manager
        spacing: 5
    }
}

