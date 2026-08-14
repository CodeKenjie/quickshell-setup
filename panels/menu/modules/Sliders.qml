import QtQuick
import QtQuick.Controls
import Quickshell.Services.Pipewire
import Quickshell.Io
import '../../..'

Column {
    id: sliders
    spacing: 5

    Process {
        id: getBrightness
        command: ['ddcutil', 'getvcp', '10', '--terse']
        running: true

        stdout: StdioCollector {
            onStreamFinished: function() {
                const parts = text.trim().split(/\s+/)

                if(parts.length >= 4){
                    brightnessSlider.value = parseInt(parts[3]) / 100
                    brightnessValue.text = parts[3] + '%'
                }
            }
        }
    }

    Process {
        id: brightnessProcess
    }

    Rectangle {
        id: volume
        implicitWidth:  rect_a.implicitWidth
        implicitHeight: rect_a.implicitHeight
        color: Globals.none

        property var sink: Pipewire.defaultAudioSink
        readonly property bool ready: sink && sink.ready
        readonly property bool muted: ready && sink.audio.muted
        readonly property double vol: ready ? sink.audio.volume : 0

        Row {
            id: rect_a
            spacing: 10

            Text {
                id: volumeIcon
                anchors.verticalCenter: parent.verticalCenter
                color: Globals.fontColor
                font.pixelSize: Globals.icon
                font.family: Globals.fontFam
                text: {
                    if(volume.muted) {
                        return ' '
                    } else if(volumeSlider.value === 0){
                        return ' '
                    } else if (volumeSlider.value <= 0.5){
                        return ' '
                    } else {
                        return ' '
                    }
                }
            }

            Slider {
                id: volumeSlider
                anchors.verticalCenter: parent.verticalCenter
                from: 0
                to: 1
                live: true
                width: 200
                value: volume.vol
                height: 5

                background: Rectangle {
                    x: volumeSlider.leftPadding
                    y: volumeSlider.height / 2 - height / 2
                    width: volumeSlider.width
                    height: parent.height
                    radius: height / 2
                    color: Globals.hoverBg

                    Rectangle {
                        width: volumeSlider.visualPosition * parent.width
                        height: parent.height
                        radius: parent.radius
                        color: volume.muted ? Globals.none : Globals.fontColor
                    }
                }

                handle: Rectangle {
                    x: volumeSlider.leftPadding + volumeSlider.visualPosition * (volumeSlider.width - width)
                    y: volumeSlider.topPadding + volumeSlider.height / 2 - height / 2
                    width: Globals.mIcon
                    height: Globals.mIcon
                    color: Globals.btnColor
                    radius: height / 2
                    border.color: Globals.fontColor
                    visible: !volume.muted

                    HoverHandler {
                        cursorShape: Qt.PointingHandCursor
                    }
                }

                onMoved: {
                    volume.sink.audio.volume = volumeSlider.value
                }
            }

            Text {
                anchors.verticalCenter: parent.verticalCenter
                color: Globals.fontColor
                font.pixelSize: Globals.mfontSize
                font.family: Globals.fontFam
                text: Math.round(volume.vol * 100) + '%'
            }

            PwObjectTracker { 
                objects: [ volume.sink ]
            }
        }
    }


    Rectangle {
        id: brightness
        implicitWidth:  rect_b.implicitWidth
        implicitHeight: rect_b.implicitHeight
        color: Globals.none

        Row {
            id: rect_b
            spacing: 10

            Text {
                id: brightnessIcon
                anchors.verticalCenter: parent.verticalCenter
                color: Globals.fontColor
                font.pixelSize: Globals.icon
                font.family: Globals.fontFam

                text: {
                    if(brightnessSlider.value === 0){
                        return '󰃞 '
                    } else if (brightnessSlider.value <= 0.5){
                        return '󰃝 '
                    } else {
                        return '󰃠 '
                    }
                }
            }

            Slider {
                id: brightnessSlider
                anchors.verticalCenter: parent.verticalCenter
                from: 0
                to: 1
                stepSize: 0.1
                live: true
                width: 200
                height: 5

                background: Rectangle {
                    x: brightnessSlider.leftPadding
                    y: brightnessSlider.height / 2 - height / 2
                    width: brightnessSlider.width
                    height: parent.height
                    radius: height / 2
                    color: Globals.hoverBg

                    Rectangle {
                        width: brightnessSlider.visualPosition * parent.width
                        height: parent.height
                        radius: parent.radius
                        color: Globals.fontColor
                    }
                }

                handle: Rectangle {
                    x: brightnessSlider.leftPadding + brightnessSlider.visualPosition * (brightnessSlider.availableWidth - width)
                    y: brightnessSlider.topPadding + brightnessSlider.availableHeight / 2 - height / 2
                    width: Globals.mIcon
                    height: Globals.mIcon
                    color: Globals.btnColor
                    radius: height / 2
                    border.color: Globals.fontColor

                    HoverHandler {
                        cursorShape: Qt.PointingHandCursor
                    }
                }


                snapMode: Slider.SnapAlways

                onMoved: brightnessTimer.restart()
            }

            Text {
                anchors.verticalCenter: parent.verticalCenter
                id: brightnessValue
                color: Globals.fontColor
                font.pixelSize: Globals.mfontSize
                font.family: Globals.fontFam
            }


            Timer {
                id: brightnessTimer
                interval: 120
                repeat: false

                onTriggered:{
                    const b = Math.round(brightnessSlider.value * 100)
                    brightnessProcess.command = [ 'ddcutil', 'setvcp', '10', b.toString()]
                    brightnessProcess.running = true
                    getBrightness.running = true
                }
            }
        }
    }
}
