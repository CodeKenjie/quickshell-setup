pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io
import "Themes.js" as Themes

Singleton {
    id: white

    property string themeName: 'light'
    property var currentTheme: Themes.colors[themeName] ?? Themes.colors.light

    readonly property string themeFile: '/home/kenjie/.config/theme.txt'

    FileView {
        id: themeStore
        path: white.themeFile
        onLoaded: {
            const saved = text().trim()
            if (Themes.colors[saved]) white.themeName = saved
        }
    }

    function setTheme(name) {
        if (!Themes.colors[name]) return
        themeName = name
        themeStore.setText(name)
    }

    property bool openMenu: false
    property bool openMxr: false
    property bool openNotifPanel: false
    property bool openLauncher: false
    property bool openWp: false
    property bool openThemes: false
    property bool sidePanel: false
    property bool outputManager: false
    property bool sourceManager: false
    property bool btManager: false
    property bool netManager: false
    property bool pinTopBar: false

    property string wallpapers: '/home/kenjie/Pictures/Wallpapers'
    property string fontFam: 'JetBrainsMono Nerd Font'
    property string terminal: 'ghostty'
    property int topBarHideInterval: 3 * 1000

    property color none: "transparent"
    property color shadowColor: currentTheme.shadow
    property color bgColor: currentTheme.background
    property color criticalBorder: currentTheme.red
    property color hoverBg: currentTheme.hoverBg
    property color btnColor: currentTheme.button
    property color borderColor: currentTheme.border
    property color fontColor: currentTheme.foreground
    property color altfontColor: currentTheme.altforeground
    property color activeWS: bgColor
    property color inactiveWS: currentTheme.muted

    property int height: 30
    property int topMargin: 5
    property int sideMargin: 5
    property int sideWidth: 1920 / 4
    property int sideHeight: 1080 / 2
    property int radius: height / 6
    property int statRadius: 4
    property int borderWidth: 2
    property int fontSize: 16 
    property int mfontSize: 12
    property int sfontSize: 10
    property int bigIcon: 26
    property int icon: 16
    property int mIcon: 12
    property int sIcon: 10 
}
