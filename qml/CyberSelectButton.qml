import QtQuick 2.15
import QtQuick.Controls 2.15

Item {
    id: item1
    width: parent ? parent.width : 260
    height: 70

    property string displayText: "DEFAULT"
    property bool active: false

    signal cliced()

    // Button background
    Rectangle {
        id: buttonBg
        anchors.fill: parent
        anchors.leftMargin: 8
        anchors.rightMargin: 8
        anchors.topMargin: 2
        anchors.bottomMargin: 2
        color: active ? "#0d1f18" : (mouseArea.containsMouse ? "#141a22" : "transparent")
        radius: 4

        Behavior on color {
            ColorAnimation { duration: 200; easing.type: Easing.OutCubic }
        }

        // Left active indicator bar
        Rectangle {
            id: activeBar
            anchors.left: parent.left
            anchors.top: parent.top
            anchors.bottom: parent.bottom
            anchors.topMargin: 6
            anchors.bottomMargin: 6
            width: active ? 3 : (mouseArea.containsMouse ? 2 : 1)
            color: active ? "#00FF9C" : (mouseArea.containsMouse ? "#00E5A0" : "#2a3040")
            radius: 2

            Behavior on color {
                ColorAnimation { duration: 200; easing.type: Easing.OutCubic }
            }
            Behavior on width {
                NumberAnimation { duration: 200; easing.type: Easing.OutCubic }
            }

            // Glow effect on active bar
            Rectangle {
                visible: active
                anchors.fill: parent
                anchors.margins: -4
                color: "transparent"
                radius: 6
                border.color: "#00FF9C"
                border.width: 1
                opacity: 0.3

                SequentialAnimation on opacity {
                    loops: Animation.Infinite
                    running: active
                    NumberAnimation { from: 0.15; to: 0.4; duration: 1500; easing.type: Easing.InOutSine }
                    NumberAnimation { from: 0.4; to: 0.15; duration: 1500; easing.type: Easing.InOutSine }
                }
            }
        }

        // Bottom subtle border
        Rectangle {
            anchors.bottom: parent.bottom
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.leftMargin: 12
            anchors.rightMargin: 12
            height: 1
            color: "#1e2330"
            opacity: 0.5
        }

        // Button text — responsive, anchored properly
        Text {
            id: text1
            anchors.left: activeBar.right
            anchors.leftMargin: 16
            anchors.right: parent.right
            anchors.rightMargin: 8
            anchors.verticalCenter: parent.verticalCenter
            color: active ? "#00FF9C" : (mouseArea.containsMouse ? "#c0c8d4" : "#6b7a8d")
            text: displayText
            font.pixelSize: Math.min(24, parent.width * 0.12)
            font.family: "Cyber Alert"
            font.letterSpacing: 2
            horizontalAlignment: Text.AlignLeft
            verticalAlignment: Text.AlignVCenter
            elide: Text.ElideRight

            Behavior on color {
                ColorAnimation { duration: 200; easing.type: Easing.OutCubic }
            }
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor

        onClicked: {
            cliced()
        }
    }
}
