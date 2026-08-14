import QtQuick
import QtQuick.Controls
import Quickshell.Io
import "../../.."

Rectangle {
    id: cpu
    implicitHeight: content.implicitHeight
    implicitWidth: Globals.sideWidth
    color: Globals.none

    property int usage: 0
    property double lastIdle: 0
    property double lastTotal: 0

    Process {
        id: runCpuProc
        command: [ 'sh', '-c', 'head -1 /proc/stat' ]
        stdout: SplitParser {
            onRead: data => {
                if (!data) return

                var parts = data.trim().split(/\s+/)

                let user = parseInt(parts[1]) || 0
                let nice = parseInt(parts[2]) || 0
                let sys = parseInt(parts[3]) || 0
                let idle = parseInt(parts[4]) || 0
                let iowait = parseInt(parts[5]) || 0
                let irq = parseInt(parts[6]) || 0
                let softirq = parseInt(parts[7]) || 0

                let total = user + nice + sys + idle + iowait + irq + softirq
                let idleTime = idle + iowait

                if (cpu.lastTotal > 0) {
                    let totalDiff = total - cpu.lastTotal
                    let idleDiff = idleTime - cpu.lastIdle
                    if(totalDiff > 0){
                        cpu.usage = Math.round(100 * (totalDiff - idleDiff) / totalDiff)
                    }
                }

                cpu.lastTotal = total
                cpu.lastIdle = idleTime
            }
        }

        Component.onCompleted: runCpuProc.running = true
    }

    Process {
        command: [ 'notify-send', '-u', 'Critical', 'CPU Warning', 'CPU is usage is getting to a dangerous levels, DO SOMETHING ABOUT IIITTT!!!!!! \nCurrent CPU: ' + cpu.usage ]
        running: {
            if(cpu.usage >= 50){
                return true
            }
            return false
        }
    }

    Timer {
        interval: 1000
        running: Globals.sidePanel
        repeat: true
        onTriggered: runCpuProc.running = true
    }

    Row {
        id: content
        anchors.centerIn: parent
        spacing: 10

        Text {
            color: Globals.fontColor
            font.pixelSize: Globals.fontSize
            font.family: Globals.fontFam
            font.bold: true
            text: ' CPU:'
        }

        ProgressBar {
            id: bar
            anchors.verticalCenter: parent.verticalCenter

            from: 0
            to: 100
            value: cpu.usage

            background: Rectangle {
                implicitHeight: 10
                implicitWidth: 200
                radius: height/ 2
                color: Globals.hoverBg
            }

            contentItem: Item { 
                implicitWidth: 200
                implicitHeight: Globals.fontSize

                Rectangle {
                    width: bar.visualPosition * parent.width
                    height: parent.height
                    radius: height / 2
                    color: Globals.fontColor
                }
            }
        }

        Text {
            color: Globals.fontColor
            font.pixelSize: Globals.fontSize
            font.family: Globals.fontFam
            text: cpu.usage + '%'
        }
    }
}
