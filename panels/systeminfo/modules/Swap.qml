import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Basic
import Quickshell.Io
import "../../.."

Rectangle {
    id: swap
    implicitHeight: contents.implicitHeight
    implicitWidth: Globals.sideWidth / 2

    property string used: ''
    property string total: ''
    property string free: ''

    color: Globals.none

    Process {
        id: getSwap
        command: ['/home/kenjie/scripts/swap.sh']

        stdout: StdioCollector { 
            onStreamFinished: function (){ 
                let values = this.text.split('/')

                swap.used =  values[0]
                swap.total = values[1]
                swap.free = values[2]
            }
        }
    }

    Timer { 
        interval: 1000
        running: Globals.sidePanel
        repeat: true
        onTriggered: {
            getSwap.running = false
            Qt.callLater(() => {
                getSwap.running = true
            })
        }
    }

    Component.onCompleted: { getSwap.running = true }


    Column {
        id: contents
        anchors.centerIn: parent
        spacing: 5

        Row {
            spacing: 10

            Text {
                color: Globals.fontColor
                font.family: Globals.fontFam
                font.pixelSize: Globals.mfontSize
                font.bold: true
                opacity: 0.5
                width: col1.width
                text: 'SWAP'
            }

            Text {
                color: Globals.fontColor
                font.family: Globals.fontFam
                font.pixelSize: Globals.mfontSize
                font.bold: true
                horizontalAlignment: Text.AlignRight
                width: col2.width + col3.width + 10
                opacity: 0.5

                text:"Free: " + parseFloat(swap.free) + "Gb"
            }
        }

        Row {
            spacing: 10

            Text {
                id: col1
                color: Globals.fontColor
                font.family: Globals.fontFam
                font.pixelSize: Globals.mfontSize
                font.bold: true
                opacity: 0.5

                text: parseFloat(swap.used) + "Gb"
            }

            ProgressBar {
                id: col2
                from: 0
                to: parseFloat(swap.total)
                value: parseFloat(swap.used)
                anchors.verticalCenter: parent.verticalCenter

                background: Rectangle {
                    implicitHeight: 3
                    implicitWidth: 100
                    radius: height/ 2
                    color: Globals.hoverBg
                }

                contentItem: Item { 
                    implicitWidth: 100
                    implicitHeight: 3

                    Rectangle {
                        width: col2.visualPosition * parent.width
                        height: parent.height
                        radius: height / 2
                        color: Globals.fontColor
                    }
                }
            }


            Text {
                id: col3
                color: Globals.fontColor
                font.family: Globals.fontFam
                font.pixelSize: Globals.mfontSize
                font.bold: true
                opacity: 0.5

                text: parseFloat(swap.total) + "Gb"
            }

        }
    }
}
