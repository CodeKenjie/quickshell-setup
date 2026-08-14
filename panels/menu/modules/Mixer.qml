import QtQuick
import Quickshell.Hyprland
import QtQuick.Controls
import Quickshell.Services.Pipewire
import "../../.."

Rectangle {
    id: mixer
    implicitHeight: Globals.openMxr ?contents.implicitHeight + 20 : 0
    implicitWidth: contents.implicitWidth + 20
    color: Globals.bgColor
    border.width: 2
    border.color: Globals.borderColor
    radius: Globals.statRadius
    clip: true

    property var sink: Pipewire.defaultAudioSink
    property var source: Pipewire.defaultAudioSource
    readonly property bool sinkReady: sink && sink.ready
    readonly property bool sourceReady: source && source.ready

    GlobalShortcut {
        name: 'openMixer'
        onPressed: {
            Globals.openMxr = !Globals.openMxr
            Globals.openNotifPanel = false
            Globals.sidePanel = false
        }
    }

    ScrollView {
        anchors.centerIn: parent
        width: Math.min(Globals.sideWidth, contents.width)
        height: contents.implicitHeight

        Row{
            id: contents
            spacing: 5

            Repeater {  
                model: Pipewire.nodes.values.filter(n => n.audio?.volume !== undefined)

                Rectangle {
                    implicitHeight: layout.implicitHeight
                    implicitWidth: layout.implicitWidth
                    color: Globals.none
                    visible: modelData.ready

                    Column {
                        id: layout
                        anchors.centerIn: parent
                        spacing: 5

                        Text {
                            id: stream
                            horizontalAlignment: Text.AlignHCenter
                            color: Globals.fontColor
                            font.pixelSize: Globals.sfontSize
                            font.family: Globals.fontFam
                            width: 50
                            clip: true
                            text: modelData.isStream ? 'Program' : 'Hardware'
                        }

                        Slider {
                            id: volumeSlider
                            anchors.horizontalCenter: parent.horizontalCenter
                            orientation: Qt.Vertical
                            height: 200
                            width: 5

                            from: 0
                            to: 1
                            value: modelData.audio?.volume

                            onMoved: modelData.audio.volume = volumeSlider.value

                            background: Rectangle {
                                x: volumeSlider.width / 2 - width / 2
                                width: parent.width
                                height: parent.height
                                radius: height / 2
                                color: Globals.hoverBg

                                Rectangle {
                                    width: parent.width
                                    height: volumeSlider.position * parent.height
                                    y: parent.height - height
                                    radius: parent.radius
                                    color: Globals.fontColor
                                    visible: !modelData.audio.muted
                                }
                            }

                            handle: Rectangle {
                                width: Globals.mIcon
                                height: Globals.mIcon

                                x: volumeSlider.width / 2 - width / 2
                                y: (1 - volumeSlider.position) * (volumeSlider.height - height)

                                color: Globals.btnColor
                                radius: height / 2
                                border.color: Globals.fontColor
                                visible: !modelData.audio.muted

                                HoverHandler {
                                    cursorShape: Qt.PointingHandCursor
                                }
                            }
                        }

                        Text {
                            id: icon
                            horizontalAlignment: Text.AlignHCenter
                            color: Globals.fontColor
                            font.pixelSize: Globals.mIcon
                            font.family: Globals.fontFam
                            width: stream.width
                            clip:true
                            text: {
                                if(modelData.audio?.muted) {
                                    return ' '
                                } else if(volumeSlider.value === 0){
                                    return ' '
                                } else if (volumeSlider.value <= 0.5){
                                    return ' '
                                } else {
                                    return ' '
                                }
                            }

                            MouseArea {
                                anchors.fill: parent
                                cursorShape: Qt.PointingHandCursor
                                onClicked: modelData.audio.muted = !modelData.audio?.muted
                            }
                        }

                        Text {
                            id: name
                            color: Globals.fontColor
                            font.pixelSize: Globals.sfontSize
                            font.family: Globals.fontFam
                            width: Math.min(name.implicitWidth, 50)
                            clip:true
                            text: modelData.description || modelData.name
                        }

                        Text {
                            id: type
                            color: Globals.fontColor
                            horizontalAlignment: Text.AlignHCenter
                            font.pixelSize: Globals.sfontSize
                            font.family: Globals.fontFam
                            width: stream.width
                            clip: true
                            text: modelData.isSink ? 'Output' : 'Input'
                        }
                    }

                    PwObjectTracker {
                        objects: [ modelData ]
                    }
                }
            }
        }

    }

    PwObjectTracker {
        objects: [ mixer.sink, mixer.source ]
    }

    Timer {
        interval: 10 * 1000
        running: mouse.hovered ? false : Globals.openMxr
        onTriggered: Globals.openMxr = false
    }

    Behavior on implicitHeight {
        NumberAnimation { duration: 200 }
    }

    HoverHandler {
        id: mouse
    }
}
