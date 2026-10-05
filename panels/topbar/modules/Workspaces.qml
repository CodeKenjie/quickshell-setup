import QtQuick
import Quickshell
import Quickshell.Hyprland
import "../../.."

Row {
    id: root
    spacing: 5

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: Hyprland.refreshWorkspaces()
    }

    readonly property var realWorkspaces: Hyprland.workspaces.values.filter(w => w.id > 0)
    readonly property int count: realWorkspaces.reduce((max, w) => Math.max(max, w.id), 0)
    readonly property int focusedId: Hyprland.focusedWorkspace ? Hyprland.focusedWorkspace.id : -1

    Repeater {
        model: root.count

        Rectangle {
            id: workspace


            readonly property int wsId: index + 1
            property bool isActive: root.focusedId === wsId
            readonly property bool hasWindows: root.realWorkspaces.some(w => w.id === wsId)

            width: Globals.height / 2
            height: Globals.height / 2
            radius: height / 2
            border.width: workspace.isActive ? 4 : 3

            border.color: Globals.inactiveWS

            color: workspace.isActive ? Globals.activeWS : hasWindows ? Globals.none : Globals.inactiveWS

            Behavior on color {
                ColorAnimation { duration: 150 }
            }
        }
    }


}

