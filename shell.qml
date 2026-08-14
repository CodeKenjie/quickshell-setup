//@ pragma UseQApplication
import Quickshell
import QtQuick
import "panels/launcher"
import "panels/topbar"
import "panels/menu"
import "panels/systeminfo"
import "panels/wallpapers"
import "panels/theme"

Scope {

    Launcher {}

    Topbar { }

    Menu { }

    System { }

    WallpaperChooser { }

    ThemeSwitcher { }
}
