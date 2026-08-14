import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Basic
import Quickshell
import Quickshell.Io
import "../../.."

Rectangle {
    id: ram
    implicitHeight: contents.implicitHeight
    implicitWidth: Globals.sideWidth / 2

    property string used: ''
    property string total: ''
    property string free: ''
    property string avail: ''

    color: Globals.none

    Process {
        id: getRam
        command: ['/home/kenjie/scripts/ram.sh']

        stdout: StdioCollector { 
            onStreamFinished: function (){ 
                let values = this.text.split('/')

                ram.used =  values[0]
                ram.total = values[1]
                ram.free = values[2]
                ram.avail = values[3]
            }
        }
    }

    Process {
        id: notify
        command: [ 'notify-send', '-u', 'Critical', 'RAM Warning', 'Your ram is currently at a high level please reduce your running programs \nCurrent RAM: ' + ram.used ]
        running: {
            if(ram.used >= 10){
                return true
            }
            return false
        }
    }

    Timer { 
        interval: 1000
        running: Globals.sidePanel
        repeat: true
        onTriggered: {
            getRam.running = false
            Qt.callLater(() => {
                getRam.running = true
            })
        }
    }

    Component.onCompleted: { getRam.running = true }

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
                text: 'RAM'
            }

           Text {
                color: Globals.fontColor
                font.family: Globals.fontFam
                font.pixelSize: Globals.mfontSize
                font.bold: true
                horizontalAlignment: Text.AlignHCenter
                width: col2.width
                opacity: 0.5

                text:"Free: " + parseFloat(ram.free) + "Gb"
            }

            Text {
                color: Globals.fontColor
                font.family: Globals.fontFam
                font.pixelSize: Globals.mfontSize
                font.bold: true
                width: col3.width
                opacity: 0.5

                text: parseFloat(ram.avail) + "Gb"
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

                text: parseFloat(ram.used) + "Gb"
            }

            ProgressBar {
                id: col2
                from: 0
                to: parseFloat(ram.total)
                value: parseFloat(ram.used)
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

                text: parseFloat(ram.total) + "Gb"
            }

        }
    }
}
