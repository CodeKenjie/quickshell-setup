import QtQuick
import QtQuick.Effects
import Quickshell
import Quickshell.Io
import Quickshell.Hyprland
import Quickshell.Widgets
import "../.."
import "../../Themes.js" as Themes

PanelWindow {
    anchors {
        top: true
        bottom: true
        right: true
        left: true
    }
    exclusiveZone: 0
    color: Globals.none
    focusable: true
    visible: Globals.openThemes

    onVisibleChanged: {
        if(visible){
            list.forceActiveFocus()
        }
    }

    GlobalShortcut {
        name: 'openThemes'
        onPressed:{
            Globals.openWp = false
            Globals.openThemes = !Globals.openThemes
        }
    }

    mask: Region {
        regions: [
            Region { item: center }
        ]
    }

    ClippingRectangle {
        id: center
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        implicitHeight: Globals.openThemes ? 200 : 0
        implicitWidth: 500
        color: Globals.bgColor
        topLeftRadius: Globals.statRadius
        topRightRadius: Globals.statRadius
        border.width: Globals.borderWidth
        border.color: Globals.borderColor

        property string wallpaper: ''

        Process {
            id: getWallpaper
            command: [ 'cat', '/home/kenjie/.config/wallpaper.txt' ]
            stdout: StdioCollector {
                onStreamFinished: function () {
                    center.wallpaper = this.text.trim()
                }
            }
        }

        Process {
            id: setTheme
        }

        Component.onCompleted: getWallpaper.running = true

        Timer {
            interval: 1000
            running: Globals.openThemes
            onTriggered: getWallpaper.running = true
        }

        Timer {
            id: hide
            interval: 1000
            onTriggered: Globals.openThemes = false
        }

        Text {
            anchors.left: parent.left
            anchors.leftMargin: Globals.sideMargin
            color: Globals.fontColor
            font.pixelSize: Globals.sfontSize
            font.family: Globals.fontFam
            font.bold: true
            text: 'Available Themes:'
        }

        ListView {
            id: list
            model: Themes.names

            anchors.fill: parent
            orientation: ListView.Horizontal
            currentIndex: 0
            spacing: 0
            focus: Globals.openThemes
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

            Keys.onEscapePressed: Globals.openThemes = false

            Keys.onTabPressed: currentIndex = (currentIndex + 1) % count

            Keys.onBacktabPressed: currentIndex = (currentIndex - 1 + count) % count

            Keys.onReturnPressed: {
                let selected = list.model[currentIndex]
                if(Themes.colors[selected]){
                    Globals.currentTheme = Themes.colors[selected]
                }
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
                border.color: Themes.colors[modelData].border
                opacity: ListView.isCurrentItem ? 1 : 0.5
                scale: ListView.isCurrentItem ? 1.1 : 1
                z: ListView.isCurrentItem ? 10 : 0

                Image {
                    anchors.fill: parent
                    anchors.margins: Globals.borderWidth
                    source: center.wallpaper
                    sourceSize.height: 300
                    sourceSize.width: 400
                    fillMode: Image.PreserveAspectCrop
                    cache: true
                    asynchronous: true
                    z: 1
                }

                RectangularShadow {
                    anchors.fill: island
                    radius: island.radius
                    color: Themes.colors[modelData].shadow
                    blur: 25
                    spread: 0.2
                    opacity: 0.5
                    offset: Qt.vector2d(0, 0)
                    z: 10
                }

                Rectangle {
                    id: island
                    anchors.centerIn: parent
                    implicitHeight: contents.implicitHeight + 10
                    implicitWidth: parent.implicitWidth - parent.radius - Globals.sideMargin
                    radius: Globals.radius
                    color: mouse.hovered ? Themes.colors[modelData].hoverBg : Themes.colors[modelData].background
                    z: 10

                    Row {
                        id: contents
                        anchors.centerIn: parent
                        spacing: 10

                        Text {
                            anchors.verticalCenter: parent.verticalCenter
                            color: mouse.hovered ? Themes.colors[modelData].muted : 'lightblue'
                            font.pixelSize: Globals.fontSize
                            font.family: Globals.fontFam
                            font.bold: true
                            text: ''
                        }

                        Text {
                            id: name
                            color: mouse.hovered ? Themes.colors[modelData].altforeground : Themes.colors[modelData].foreground
                            font.pixelSize: Globals.fontSize
                            font.family: Globals.fontFam
                            font.bold: true
                            text: modelData.toUpperCase()
                        }
                    }

                    HoverHandler {
                        id: mouse
                        cursorShape: Qt.PointingHandCursor
                    }
                }
            }
        }

        Behavior on implicitHeight {
            NumberAnimation { duration: 200 }
        }
    }
}
