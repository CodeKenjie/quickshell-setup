import QtQuick
import QtQuick.Effects
import Quickshell
import Quickshell.Io
import Quickshell.Widgets
import Quickshell.Hyprland
import "../.."

PanelWindow {
    anchors {
        top: true
        bottom: true
        left: true
        right: true
    }
    exclusiveZone: 0
    color: Globals.none
    focusable: true
    visible: Globals.openWp

    onVisibleChanged: {
        if(visible){
            list.forceActiveFocus()
        }
    }

    mask: Region {
        regions: [
            Region { item: container }
        ] 
    }

    RectangularShadow {
        anchors.fill: container
        radius: container.radius
        color: Globals.shadowColor
        blur: 25
        spread: 0.2
        opacity: 0.5
        offset: Qt.vector2d(0, 0)
    }

    ClippingRectangle {
        id: container
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        implicitHeight: Globals.openWp ? 200 : 0
        implicitWidth: 500
        topLeftRadius: Globals.statRadius
        topRightRadius: Globals.statRadius
        border.width: Globals.borderWidth
        border.color: Globals.borderColor
        color: Globals.bgColor

        onImplicitHeightChanged: {
            if(container.implicitHeight > 0){
                list.forceActiveFocus()
            }
        }

        property var pics: []

        GlobalShortcut {
            name: "openWp"
            onPressed: {
                Globals.openThemes = false
                Globals.openWp = !Globals.openWp
            }
        }

        Process {
            id: listPic
            command: [ 'ls', Globals.wallpapers ]

            stdout: StdioCollector {
                onStreamFinished: {
                    let collectedPics = this.text.trim().split('\n').filter(name => name.length > 0)
                    container.pics = collectedPics
                }
            }
        }

        Timer {
            interval: 1000
            running: Globals.openWp
            repeat: true
            onTriggered: {
                listPic.running = false

                Qt.callLater(() => listPic.running = true)
            }
        }

        Process {
            id: remove
        }

        Process {
            id: setWp
        }

        Timer {
            id: hide
            interval: 1000
            onTriggered: Globals.openWp = false
        }

        Component.onCompleted: listPic.running = true 

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            color: Globals.fontColor
            font.pixelSize: Globals.sfontSize
            font.family: Globals.fontFam
            text: list.model[list.currentIndex] ? list.model[list.currentIndex] : ''
        }

        ListView {
            id: list
            model: container.pics

            anchors.fill: parent
            orientation: ListView.Horizontal
            currentIndex: 0
            spacing: 0
            focus: Globals.openWp
            activeFocusOnTab: true
            snapMode: ListView.SnapToItem

            highlightFollowsCurrentItem: true
            highlightRangeMode: ListView.StrictlyEnforceRange
            highlightMoveDuration: 500
            highlightResizeDuration: 500
            maximumFlickVelocity: 20000
            flickDeceleration: 15000

            preferredHighlightBegin: width / 2 - 150
            preferredHighlightEnd: width / 2 + 150

            Keys.onEscapePressed: Globals.openWp = false

            Keys.onTabPressed: currentIndex = (currentIndex + 1) % count

            Keys.onBacktabPressed: currentIndex = (currentIndex - 1 + count) % count

            Keys.onReturnPressed: {
                let file = list.model[list.currentIndex]
                let path = Globals.wallpapers + '/' + file
                setWp.command = [ '/home/kenjie/scripts/set-wallpaper.sh', path ]
                setWp.running = true
            }

            Keys.onDeletePressed: {
                let file = list.model[list.currentIndex]
                let path = Globals.wallpapers + '/' + file
                remove.command = [ 'rm', path ]
                remove.running = true

                Qt.callLater(() => {
                    listPic.running = true
                })
            }

            onActiveFocusChanged: {
                if(!list.activeFocus){
                    hide.running = true
                }
            }

            delegate: Rectangle {
                id: box
                anchors.verticalCenter: parent?.verticalCenter
                implicitHeight: 150
                implicitWidth: 300
                border.width: ListView.isCurrentItem ? Globals.borderWidth : 0
                border.color: Globals.borderColor
                opacity: ListView.isCurrentItem ? 1 : 0.5
                scale: ListView.isCurrentItem ? 1.1 : 1
                z: ListView.isCurrentItem ? 10 : 5

                Image {
                    anchors.fill: parent
                    anchors.margins: Globals.borderWidth
                    source: 'file://' + Globals.wallpapers + '/' + modelData
                    sourceSize.width: 400
                    sourceSize.height: 300
                    fillMode: Image.PreserveAspectCrop
                    cache: true
                    asynchronous: true
                }

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: list.currentIndex = index
                }

                Behavior on scale {
                    NumberAnimation { duration: 200 }
                }
            }
        }

        Behavior on implicitHeight {
            NumberAnimation { duration: 200 }
        }
    }
}
