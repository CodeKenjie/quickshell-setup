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
                    visible: modelData.hasMenu

                    QsMenuAnchor {
                        id: menuAnchor
                        menu:modelData.menu
                        anchor.window: tray.parentWindow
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
                            cursorShape: Qt.PointingHandCursor
                            onClicked: {
                                if(modelData.hasMenu){
                                    menuAnchor.open
                                } else {
                                    modelData.activate(0, 0)
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
