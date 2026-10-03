import QtQuick
import QtQuick.Controls
import QtQuick.Effects
import QtQuick.Layouts
import Quickshell 
import Quickshell.Hyprland
import "../.."

PanelWindow {
    anchors {
        top: true
        bottom: true
        left: true
        right: true
    }
    visible: Globals.openLauncher
    exclusiveZone: 0
    focusable: true

    color: Globals.none

    onVisibleChanged: {
        if(visible){
            input.clear()
            input.forceActiveFocus()
        }
    }

    GlobalShortcut {
        name: 'openLauncher'
        onPressed: {
            Globals.openLauncher = !Globals.openLauncher
        }
    }

    MouseArea {
        anchors.fill: parent
        onClicked: {
            Globals.openLauncher = false
        }
    }


    ColumnLayout {
        id: layout
        anchors.centerIn: parent
        width: 600
        height: 304
        spacing: 2

        Rectangle {
            id: searchBox
            Layout.fillWidth: true
            Layout.preferredHeight: inputLayout.implicitHeight + 20
            color: Globals.bgColor
            border.width: 2
            border.color: Globals.borderColor
            radius: Globals.statRadius

            RowLayout {
                anchors.fill: parent
                id: inputLayout
                anchors.centerIn: parent
                spacing: 0

                Text {
                    Layout.preferredWidth: 50
                    horizontalAlignment: Text.AlignHCenter
                    color: Globals.fontColor
                    font.pixelSize: Globals.bigIcon
                    font.family: Globals.fontFam
                    font.bold: true
                    text: ''
                }

                TextField{
                    padding: 0
                    id: input
                    Layout.fillWidth: true
                    activeFocusOnPress: true
                    focus: true

                    color: Globals.fontColor
                    font.pixelSize: Globals.fontSize

                    Keys.onEscapePressed: {
                        Globals.openLauncher = false
                    }

                    Keys.onTabPressed: {
                        if(appList.count > 0) {
                            appList.currentIndex = (appList.currentIndex + 1) % appList.count
                        }
                    }

                    Keys.onBacktabPressed: {
                        if(appList.count > 0) {
                            appList.currentIndex = (appList.currentIndex - 1 + appList.count) % appList.count
                        }
                    }

                    Keys.onReturnPressed: {
                        if(appList.count <= 0) {
                            return
                        }

                        var entry = appList.model.values[appList.currentIndex]

                        if(entry) {
                            entry.execute();
                            Globals.openLauncher = false
                        }
                    }

                    background: Rectangle {
                        color: Globals.none
                    }

                    onActiveFocusChanged: {
                        if(!activeFocus && Globals.openLauncher){
                            forceActiveFocus()
                        }
                    }
                }

                Text {
                    Layout.preferredWidth: 50
                    horizontalAlignment: Text.AlignHCenter
                    color: Globals.fontColor
                    font.pixelSize: Globals.bigIcon
                    font.family: Globals.fontFam
                    font.bold: true
                    opacity: 0.5
                    text: ''
                }
            }
        }

        ListView {
            id: appList
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            currentIndex: 0
            highlightMoveDuration: 200
            highlightFollowsCurrentItem: true

            model: ScriptModel {
                values: DesktopEntries.applications.values.filter(
                    app => input.text === "" ||  app.name.toLowerCase().includes(input.text.toLowerCase())
                )
            }

            delegate: Item {
                id: app
                implicitHeight: 49
                implicitWidth: ListView.view.width


                readonly property bool isSelected: ListView.isCurrentItem 

                Rectangle { 
                    id: box
                    anchors.horizontalCenter: parent.horizontalCenter
                    implicitWidth: parent.width - 15
                    implicitHeight: parent.implicitHeight - 2

                    border.width: Globals.borderWidth
                    border.color: app.isSelected ? Globals.hoverBg : Globals.borderColor
                    color: app.isSelected ? Globals.hoverBg : Globals.bgColor

                    radius: Globals.statRadius
                    scale: app.isSelected ? 1.01 : 1


                    RowLayout {
                        anchors.fill: parent
                        anchors.leftMargin: 10
                        anchors.rightMargin: 10

                        Image {
                            readonly property url fallback: Qt.resolvedUrl("../../assets/arch_logo.png")
                            readonly property string themePath: modelData.icon ? Quickshell.iconPath(modelData.icon, true) : ""
                            source: themePath !== "" ? themePath : fallback
                            onStatusChanged: if(status === Image.Error) source = fallback
                            sourceSize.width: Globals.icon
                            sourceSize.height: Globals.icon
                            Layout.preferredHeight: Globals.icon
                            Layout.preferredWidth: Globals.icon
                        }

                        Text {
                            Layout.fillWidth: true
                            color: Globals.fontColor
                            font.pixelSize: Globals.fontSize
                            font.family: Globals.fontFam
                            verticalAlignment: Text.AlignVCenter
                            text: modelData.name
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: {
                            ListView.view.currentIndex = index
                            modelData.execute()
                            Globals.openLauncher = false
                        }
                    }
                }
            }
        }
    }
}
