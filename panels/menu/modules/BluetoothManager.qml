import QtQuick
import Quickshell.Bluetooth
import '../../..'

Rectangle {
    id: bluetooth
    implicitHeight: Globals.btManager ? manager.implicitHeight : 0
    implicitWidth: manager.implicitWidth
    color: Globals.none

    property var adapter: Bluetooth.defaultAdapter

    Column {
        id: manager
        spacing: 5

        Text {
            color: Globals.fontColor
            font.pixelSize: Globals.sfontSize
            font.family: Globals.fontFam
            font.bold: true
            opacity: 0.5
            text: 'Paired Devices:'
        }

        Flickable {
            height: 60
            width: 320
            clip: true

            contentHeight: list.implicitHeight
            contentWidth: list.implicitWidth

            Column {
                id: list
                Repeater {
                    model: bluetooth.adapter?.devices

                    delegate: Rectangle {
                        id: each
                        implicitWidth: model_a.implicitWidth + 20
                        implicitHeight: model_a.implicitHeight + 10
                        color: hover_a.hovered ? Globals.hoverBg : Globals.btnColor
                        radius: height / 3
                        visible: modelData.paired

                        Row {
                            id: model_a
                            anchors.centerIn: parent
                            spacing: 10

                            Text {
                                color: hover_a.hovered ? Globals.altfontColor : Globals.fontColor
                                font.pixelSize: Globals.mfontSize
                                font.family: Globals.fontFam
                                text: {
                                    modelData.connected
                                        ? '󰂱' + ' ' + modelData.name
                                        : '' + ' ' + modelData.name
                                }
                            }

                            Text {
                                color: hover_a.hovered ? Globals.altfontColor : Globals.fontColor
                                font.pixelSize: Globals.mIcon
                                font.family: Globals.fontFam
                                text: {
                                    modelData.connected ? 
                                        '󰴽 Connected'
                                    : modelData.connecting ?
                                        'Connecting ...'
                                    : ' Disconnected'
                                
                                }

                                MouseArea {
                                    anchors.fill: parent
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked: {
                                        if(modelData.connected){
                                            modelData.disconnect()
                                        } else {
                                            modelData.connect()
                                        }
                                    }
                                }
                            }

                            Text {
                                color: hover_a.hovered ? Globals.altfontColor : Globals.fontColor
                                font.pixelSize: Globals.mIcon
                                font.family: Globals.fontFam
                                text: ''

                                MouseArea {
                                    anchors.fill: parent
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked: {
                                        if(modelData.connected){
                                            modelData.disconnect()
                                        }

                                        modelData.forget()
                                    }
                                }
                            }
                        }

                        HoverHandler {
                            id: hover_a
                        }
                    }
                }
            }
        }

        Text {
            color: Globals.fontColor
            font.pixelSize: Globals.sfontSize
            font.family: Globals.fontFam
            font.bold: true
            opacity: 0.5
            text: bluetooth.adapter?.discovering ? 'Available Devices ...' : 'Available Devices:'
        }

        Flickable {
            height: 60
            width: 320
            clip: true

            contentHeight: available.implicitHeight
            contentWidth: available.implicitWidth

            Column {
                id: available
                spacing: 5
                Repeater {
                    model: bluetooth.adapter?.devices

                    delegate: Rectangle {
                        id: discovered
                        implicitWidth: model_b.implicitWidth + 20
                        implicitHeight: model_b.implicitHeight + 5
                        color: hover_b.hovered ? Globals.hoverBg : Globals.btnColor
                        radius: height / 3
                        visible: !modelData.paired && !modelData.connected

                        Timer {
                            interval: 60 * 1000
                            running: Globals.btManager
                            repeat: true
                            onTriggered: {
                                if(bluetooth.adapter?.discovering){
                                    bluetooth.adapter.discovering = false
                                }

                                Qt.callLater(() => {
                                    if(bluetooth.adapter?.enabled){
                                        bluetooth.adapter.discovering = true
                                    }
                                })
                            } 
                        }

                        Connections {
                            target: modelData

                            function onPairedChanged(){
                                if(modelData.paired){
                                    modelData.trusted = true
                                }

                            }
                        }

                        Row {
                            id: model_b
                            anchors.centerIn: parent
                            spacing: 10

                            Text {
                                color: hover_b.hovered ? Globals.altfontColor : Globals.fontColor
                                font.pixelSize: Globals.mfontSize
                                font.family: Globals.fontFam
                                text: modelData.icon
                            }

                            Text {
                                color: hover_b.hovered ? Globals.altfontColor : Globals.fontColor
                                font.pixelSize: Globals.mfontSize
                                font.family: Globals.fontFam
                                text: modelData.name
                            }

                            Text {
                                color: hover_b.hovered ? Globals.altfontColor : Globals.fontColor
                                font.pixelSize: Globals.mfontSize
                                font.family: Globals.fontFam
                                text: modelData.pairing ? 'Pairing ...' : modelData.paired ? 'Paired' : 'Pair'
                            }
                        }

                        MouseArea {
                            anchors.fill: parent
                            cursorShape: Qt.PointingHandCursor
                            onClicked: {
                                if(!modelData.paired && !modelData.connecting){
                                    modelData.pair()
                                }
                            }
                        }

                        HoverHandler {
                            id: hover_b
                        }
                    }
                }
            }
        }
    }

    Behavior on implicitHeight {
        NumberAnimation { duration: 200 }
    }

}
