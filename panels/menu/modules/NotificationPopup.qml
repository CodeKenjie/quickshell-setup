import QtQuick
import QtQuick.Layouts
import Quickshell.Services.Notifications
import "../../.."

Item {
    implicitWidth: notifs.implicitWidth
    implicitHeight: notifs.implicitHeight

    NotificationServer {
        id: server
        actionsSupported: true
        bodySupported: true
        imageSupported: true
        onNotification: n => {
            n.tracked = true
        }
    }

    Column {
        id: notifs
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        spacing: 5

        Repeater {
            model: server.trackedNotifications

            delegate: Rectangle {
                id: card
                anchors.right: parent.right
                implicitHeight: layout.implicitHeight + 20
                implicitWidth: Math.min(layout.implicitWidth + 20, Globals.sideWidth)
                color: Globals.bgColor
                radius: 10
                border.width: 2
                border.color: modelData.urgency === NotificationUrgency.Critical ? Globals.criticalBorder : Globals.borderColor
                clip: true
                visible: !Globals.openNotifPanel

                Timer {
                    interval: 5000
                    running: modelData.urgency !== NotificationUrgency.Critical
                    onTriggered: modelData.dismiss()
                }

                Timer {
                    interval: 60 * 1000
                    running: modelData.urgency === NotificationUrgency.Critical
                    onTriggered: modelData.dismiss()
                }

                Row {
                    id: layout
                    anchors.centerIn: parent

                    Image {
                        id: image
                        height: content.implicitHeight
                        width: content.implicitHeight
                        fillMode: Image.PreserveAspectFit
                        visible: source.toString() !== ''
                        source: modelData.image || modelData.appIcon || ''
                    }

                    ColumnLayout {
                        id: content
                        spacing: 2

                        Text {
                            Layout.fillWidth: true
                            color: Globals.fontColor
                            font.pixelSize: Globals.mfontSize + 1
                            font.bold: true
                            font.family: Globals.fontFam
                            elide: Text.ElideRight

                            text: modelData.summary
                        }

                        Text {
                            Layout.preferredWidth: Math.min(260, this.width)
                            color: Globals.fontColor
                            font.pixelSize: Globals.mfontSize
                            font.family: Globals.fontFam
                            wrapMode: Text.WrapAtWordBoundaryOrAnywhere
                            visible: text !== ''

                            text: modelData.body
                        }
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: modelData.dismiss()
                }
            }
        }
    }
}
