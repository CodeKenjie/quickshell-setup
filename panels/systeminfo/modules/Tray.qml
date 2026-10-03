import QtQuick
import Quickshell
import Quickshell.Services.SystemTray
import "../../.."

Rectangle {
    id: tray
    implicitHeight: contents.implicitHeight
    implicitWidth: Globals.sideWidth
    color: Globals.none
    required property var parentWindow

    Rectangle {
        id: box
        anchors.centerIn:parent
        implicitWidth: Globals.sideWidth - 20
        implicitHeight: contents.implicitHeight + 10
        color: Globals.none

        Row {
            id: contents
            anchors.verticalCenter: parent.verticalCenter
            spacing: 5

            Repeater {
                model: SystemTray.items

                Rectangle {
                    implicitWidth: icon.implicitWidth
                    implicitHeight: icon.implicitHeight
                    color: Globals.none

                    QsMenuAnchor {
                        id: menuAnchor
                        menu:modelData.menu
                        anchor.window: tray.parentWindow
                        anchor.edges: Edges.Top
                        anchor.gravity: Edges.Top
                        anchor.margins.top: -8
                    }

                    Image {
                        id:icon
                        anchors.fill: parent
                        sourceSize.width: 20
                        sourceSize.height: 20
                        fillMode: Image.PreserveAspectFit
                        smooth: true
                        source: modelData.icon

                        MouseArea {
                            anchors.fill: parent
                            acceptedButtons: Qt.LeftButton | Qt.RightButton
                            cursorShape: modelData.hasMenu ? Qt.PointingHandCursor : Qt.ArrowCursor
                            onClicked: mouse => {
                                if(mouse.button === Qt.LeftButton && !modelData.onlyMenu){
                                    modelData.activate()
                                } else if (modelData.hasMenu) {
                                    menuAnchor.anchor.rect = tray.parentWindow.contentItem.mapFromItem(icon, 0, 0, icon.width, icon.height)
                                    menuAnchor.open()
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
