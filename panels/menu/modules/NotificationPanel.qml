import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell.Hyprland
import Quickshell.Services.Notifications
import "../../.."

Rectangle {
    implicitWidth: content.implicitWidth + 20
    implicitHeight: Globals.openNotifPanel ? content.implicitHeight + 20 : 0
    color: Globals.bgColor
    border.width: 2
    border.color: Globals.borderColor
    radius: Globals.statRadius
    clip: true

    GlobalShortcut {
        name: 'openNotifPanel'
        onPressed: {
            Globals.openNotifPanel = !Globals.openNotifPanel
            Globals.openMxr = false
            Globals.sidePanel = false
        }
    }


    ListModel { id: history }

    NotificationServer {
        id: server
        actionsSupported: true
        bodySupported: true
        imageSupported: true
        onNotification: n => {
            if(n.transient) return
            if(n.appName === 'NetworkManager Applet') return
            if(n.appName === 'XPPEN') return

            n.tracked = true
            history.insert(0, {
                summary: n.summary,
                body: n.body,
                appName: n.appName,
                urgency: n.urgency,
                time: Qt.formatDateTime(new Date(), 'hh:mmAP'),
            })
        }
    }

    ColumnLayout {
        id: content
        anchors.centerIn: parent

        Row {
            Text {
                width: 350
                color: Globals.fontColor
                font.pixelSize: Globals.fontSize
                font.family: Globals.fontFam
                font.bold: true
                text: 'Notifications'
            }

            Text {
                color: Globals.criticalBorder
                font.pixelSize: Globals.fontSize
                font.family: Globals.fontFam
                font.bold: true
                visible: history.count > 0
                text: 'Clear'

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: history.clear()
                }
            }
        }

        Rectangle {
            id: box
            implicitWidth: parent.implicitWidth
            implicitHeight: Math.min(500, notifs.implicitHeight)
            color: Globals.hoverBg
            radius: Globals.statRadius / 2
            clip: true

            ScrollView {
                anchors.fill: parent
                contentWidth: availableWidth
                ScrollBar.vertical.policy: ScrollBar.AlwaysOff
                ScrollBar.horizontal.policy: ScrollBar.AlwaysOff

                ColumnLayout {
                    id: notifs
                    width: box.width
                    spacing: 2

                    Repeater {
                        model: history

                        delegate: Rectangle {
                            id: card
                            implicitHeight: layout.implicitHeight + 20
                            implicitWidth: box.implicitWidth
                            color: Globals.bgColor
                            radius: 5
                            border.width: 2
                            border.color: model.urgency === NotificationUrgency.Critical ? Globals.criticalBorder : Globals.borderColor

                            ColumnLayout {
                                id: layout
                                anchors.fill: parent
                                anchors.margins: 10

                                RowLayout {
                                    Layout.fillWidth: true

                                    Text {
                                        Layout.fillWidth: true
                                        color: Globals.fontColor
                                        font.pixelSize: Globals.sfontSize
                                        font.family: Globals.fontFam
                                        visible: model.appName !== ''
                                        elide: Text.ElideRight
                                        clip: true

                                        text: model.appName
                                    }

                                    Text {
                                        color: Globals.criticalBorder
                                        font.pixelSize: Globals.mfontSize + 1
                                        font.bold: true
                                        font.family: Globals.fontFam

                                        text: 'Delete'

                                        MouseArea {
                                            anchors.fill: parent
                                            cursorShape: Qt.PointingHandCursor
                                            onClicked: history.remove(index)
                                        }
                                    }
                                }

                                RowLayout {
                                    Layout.fillWidth: true

                                    Text {
                                        Layout.fillWidth: true
                                        color: Globals.fontColor
                                        font.pixelSize: Globals.mfontSize + 1
                                        font.bold: true
                                        font.family: Globals.fontFam
                                        clip: true
                                        elide: Text.ElideRight

                                        text: model.summary
                                    }

                                    Text {
                                        color: Globals.fontColor
                                        font.pixelSize: Globals.mfontSize + 1
                                        font.bold: true
                                        font.family: Globals.fontFam
                                        opacity: 0.5
                                        text: model.time
                                    }

                                }

                                Text {
                                    Layout.fillWidth: true
                                    color: Globals.fontColor
                                    font.pixelSize: Globals.mfontSize
                                    font.family: Globals.fontFam
                                    wrapMode: Text.WrapAtWordBoundaryOrAnywhere
                                    visible: text !== ''

                                    text: model.body
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    Behavior on implicitHeight {
        NumberAnimation { duration: 200 }
    }

    Timer {
        interval: 10 * 1000
        running: mouse.hovered ? false: Globals.openNotifPanel
        onTriggered: Globals.openNotifPanel = false
    }

    HoverHandler {
        id: mouse
    }
}
