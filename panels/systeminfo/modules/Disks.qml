import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Basic
import Quickshell
import Quickshell.Io
import "../../.."

Rectangle {
    id: mounted
    implicitWidth: Globals.sideWidth
    implicitHeight: contents.implicitHeight

    color: Globals.none

    property var disks: []

    Process {
        id: dfProc
        command: [ 'df', '-h', '--output=source,size,used,avail,pcent,target', '-x', 'efivarfs', '-x', 'tmpfs', '-x', 'devtmpfs' ]
        stdout: SplitParser {
            onRead: function(line){
                if(line.startsWith('Filesystem')) return

                const parts = line.trim().split(/\s+/)
                if(parts.length < 6) return

                mounted.disks = mounted.disks.concat([{ fs: parts[0], size: parts[1], used: parts[2], avail: parts[3], use: parts[4], mount: parts[5] }]).sort((a, b) => a.mount.localeCompare(b.mount))
            }

        }
    }

    Component.onCompleted: dfProc.running = true

    function toBytes(value){
        if(!value) return 0

        const str = value.trim()

        const num = parseFloat(str)
        const unit = str.replace(num, '').trim().toUpperCase()

        switch(unit){
            case 'K': return num * 1024
            case 'M': return num * 1024 * 1024
            case 'G': return num * 1024 * 1024 * 1024
            case 'T': return num * 1024 * 1024 * 1024 * 1024
            default: return num
        }
    }

    Rectangle {
        id: box
        anchors.centerIn: parent
        implicitWidth: Globals.sideWidth - 20
        implicitHeight: contents.implicitHeight + 10
        color: Globals.none
        border.width: 2
        border.color: Globals.borderColor
        radius: 10

        Column {
            id: contents
            anchors.centerIn: parent
            spacing: 1

            Repeater {
                model: mounted.disks

                Rectangle {
                    implicitHeight: row.implicitHeight + 5
                    implicitWidth: box.implicitWidth - 10
                    color: Globals.none
                    radius: height / 4

                    Row {
                        id: row
                        anchors.verticalCenter: parent.verticalCenter
                        spacing: 10

                        Text {
                            color: Globals.fontColor
                            font.pixelSize: Globals.mfontSize
                            font.family: Globals.fontFam
                            font.bold: true
                            width: 50
                            opacity: 0.5

                            text: {
                                const m = modelData.mount

                                if(m === '/'){
                                    return '/root'
                                }

                                const loc = modelData.mount.split('/').filter(p => p.length > 0)
                                return loc.length > 0 ? '/' + loc[loc.length - 1] : '/root'
                            }
                        }


                        Text {
                            color: Globals.fontColor
                            font.pixelSize: Globals.mfontSize
                            font.family: Globals.fontFam
                            font.bold: true
                            horizontalAlignment: Text.AlignHCenter
                            width: 50
                            text: modelData.used + 'b'
                        }

                        ProgressBar {
                            id: bar
                            from: 0.0
                            to: toBytes(modelData.size)
                            value: toBytes(modelData.used)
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
                                    width: bar.visualPosition * parent.width
                                    height: parent.height
                                    radius: height / 2
                                    color: Globals.fontColor
                                }
                            }
                        }


                        Text {
                            horizontalAlignment: Text.AlignHCenter
                            color: Globals.fontColor
                            font.pixelSize: Globals.mfontSize
                            font.family: Globals.fontFam
                            font.bold: true
                            width: 50
                            text: modelData.size + 'b'
                        }

                        Text {
                            horizontalAlignment: Text.AlignHCenter
                            color: Globals.fontColor
                            font.pixelSize: Globals.mfontSize
                            font.family: Globals.fontFam
                            font.bold: true
                            width: 30
                            text: modelData.use
                        }

                        Text {
                            color: Globals.fontColor
                            font.pixelSize: Globals.mfontSize
                            font.family: Globals.fontFam
                            font.bold: true
                            width: 110
                            opacity: 0.5
                            text:"Available: " + modelData.avail + 'b'
                        }

                    }
                }
            }
        }
    }
}
