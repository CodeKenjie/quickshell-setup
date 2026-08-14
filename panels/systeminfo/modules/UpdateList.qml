import QtQuick
import Quickshell.Io
import '../../..'

Rectangle {
    id: updateList

    implicitHeight: contents.height
    implicitWidth: Globals.sideWidth
    color: Globals.none

    property var updates: []
    property bool loading: showUpdates.running

    Process {
        id: showUpdates
        command: [ 'checkupdates' ]
        running: true

        stdout: StdioCollector {
            onStreamFinished: function () {
                let text = this.text ?? ''
                let lines = text.trim().split("\n")

                let newUpdates = []

                for (let line of lines) {
                    if (!line.trim()) continue

                    let match = line.match(/^(\S+)\s+(\S+)\s+->\s+(\S+)$/)
                    if(!match) continue

                    newUpdates.push({ name: match[1], currentVersion: match[2], newVersion: match[3] })
                }

                updates = newUpdates
            }
        }
    }

    Component.onCompleted: showUpdates.running = true

    Timer {
        interval: 10000
        running: true
        repeat: true
        onTriggered: {
            showUpdates.running = false

            Qt.callLater(() => {
                showUpdates.running = true
            })
        }
    }

    Column {
        id: contents
        anchors.centerIn: parent
        spacing: 5

        Rectangle {
            anchors.horizontalCenter: parent.horizontalCenter
            color: Globals.borderColor
            height: title.implicitHeight + 10
            width: updateList.implicitWidth
            Text {
                anchors.centerIn: parent
                id: title
                color: Globals.altfontColor
                font.pixelSize: Globals.mfontSize
                font.family: Globals.fontFam
                text: {
                    if(updates.length === 0) {
                        return '  No updates Availables ' + '[' + updates.length + ']'
                    } else {
                        return '  Updates Availables ' + '[' + updates.length + ']'
                    }
                }
            }
        }

        Flickable {
            anchors.horizontalCenter: parent.horizontalCenter
            width: updateList.implicitWidth - 20
            height: 150
            contentWidth: list.implicitWidth
            contentHeight: list.implicitHeight
            clip: true

            Column {
                id: list
                Repeater {
                    model: updates

                    Row {
                        spacing: 5
                        Text {
                            id: name
                            color: Globals.fontColor
                            font.pixelSize: Globals.mfontSize
                            font.family: Globals.fontFam
                            font.bold: true
                            width: updateList.width / 2.5
                            clip: true
                            text: {
                                if (modelData.length === 0) {
                                    return 'No updates available'
                                } else if (loading) {
                                    return 'Loading updates wait ...'
                                } else {
                                    return modelData.name
                                }
                            } 
                        }

                        Text {
                            width: 110
                            color: Globals.fontColor
                            font.pixelSize: Globals.mfontSize
                            font.family: Globals.fontFam
                            clip: true
                            text: modelData.newVersion
                        }

                        Text {
                            width: Globals.mfontSize + 20
                            horizontalAlignment: Text.AlignHCenter
                            color: Globals.fontColor
                            font.pixelSize: Globals.mfontSize
                            font.family: Globals.fontFam
                            text: '󰶻 '
                        }

                        Text {
                            width: 110
                            color: Globals.fontColor
                            font.pixelSize: Globals.mfontSize
                            font.family: Globals.fontFam
                            clip: true
                            text: modelData.newVersion
                        }
                    }
                }
            } 
        }
    }
}
