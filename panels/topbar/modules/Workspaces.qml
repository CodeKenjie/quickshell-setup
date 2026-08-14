import QtQuick
import Quickshell
import Quickshell.Hyprland
import "../../.."

Row {
    spacing: 5

    Repeater {
        model: Hyprland.workspaces

        Rectangle {
            id: workspace

            property bool isActive: modelData.focused


            Timer {
                interval: 1000
                running: true
                repeat: true
                onTriggered: Hyprland.refreshWorkspaces()
            }

            width: Globals.height / 2
            height: Globals.height / 2
            radius: height / 2
            border.width: workspace.isActive ? 4 : 3

            border.color: Globals.inactiveWS

            color: workspace.isActive ? Globals.activeWS : Globals.inactiveWS

            Behavior on color {
                ColorAnimation { duration: 150 }
            }
        }
    }


}

