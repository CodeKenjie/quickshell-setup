import QtQuick
import QtQuick.Layouts
import Quickshell.Services.Pipewire
import "../../.."

Rectangle {
    id: source
    implicitHeight: Globals.sourceManager ? manager.implicitHeight : 0
    implicitWidth: manager.implicitWidth
    color: Globals.none

    ColumnLayout {
        id: manager

        Text {
            color: Globals.fontColor
            font.pixelSize: Globals.sfontSize
            font.family: Globals.fontFam
            font.bold: true
            opacity: 0.5
            text: 'Source Devices:'
        }

        Repeater {
            model: Pipewire.nodes.values.filter(n => !n.isSink && n.properties['media.class'] === 'Audio/Source')

            delegate: Rectangle {
                implicitHeight: content.implicitHeight + 10
                implicitWidth: content.implicitWidth + 20
                color: mouse.hovered ? Globals.hoverBg : Globals.btnColor
                radius: height / 3
                visible: modelData.ready && !modelData.isStream

                RowLayout {
                    id: content
                    anchors.centerIn: parent
                    spacing: 10

                    Text {
                        id: name
                        Layout.preferredWidth: Math.min(name.implicitWidth, 200)
                        color: mouse.hovered ? Globals.altfontColor : Globals.fontColor
                        font.pixelSize: Globals.mfontSize
                        font.family: Globals.fontFam
                        clip: true
                        text: modelData?.description || modelData?.name

                        MouseArea {
                            anchors.fill : parent
                            cursorShape: Qt.PointingHandCursor
                            onClicked: {
                                Pipewire.preferredDefaultAudioSource = modelData
                            }
                        }
                    }

                    Text {
                        horizontalAlignment: Text.AlignHCenter
                        color: mouse.hovered ? Globals.altfontColor : Globals.fontColor
                        font.pixelSize: Globals.mfontSize
                        font.family: Globals.fontFam
                        text: modelData === Pipewire?.preferredDefaultAudioSource ? '- In use' : ''
                    }
                }

                PwObjectTracker {
                    objects: [ modelData ]
                }

                HoverHandler {
                    id: mouse
                }
            }
        }
    }

    Behavior on implicitHeight {
        NumberAnimation { duration: 200 }
    }
}
