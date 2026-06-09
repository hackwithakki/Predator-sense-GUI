import QtQuick 2.15
import QtQuick.Controls 2.15

Item {
    id: container
    width: 390
    height: 542 * container.width / 390

    property string mode: ""
    property string description: ""
    property string source: ""
    signal clickedWrapper()

    // Scale animation on hover
    scale: mouseArea.containsMouse ? 1.03 : 1.0
    Behavior on scale {
        NumberAnimation { duration: 200; easing.type: Easing.OutCubic }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor

        onClicked: {
            clickedWrapper();
        }
    }

    // Card background
    Rectangle {
        id: cardBg
        anchors.fill: parent
        anchors.margins: 4
        radius: 12
        color: "#12141a"
        border.color: mouseArea.containsMouse ? "#00FF9C" : "#1e2330"
        border.width: mouseArea.containsMouse ? 2 : 1

        Behavior on border.color {
            ColorAnimation { duration: 200; easing.type: Easing.OutCubic }
        }

        // Top accent line
        Rectangle {
            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter
            width: mouseArea.containsMouse ? parent.width * 0.5 : parent.width * 0.3
            height: 2
            radius: 1
            color: "#00FF9C"
            opacity: mouseArea.containsMouse ? 0.8 : 0.4

            Behavior on width {
                NumberAnimation { duration: 300; easing.type: Easing.OutCubic }
            }
            Behavior on opacity {
                NumberAnimation { duration: 200 }
            }
        }

        // Hover glow overlay
        Rectangle {
            anchors.fill: parent
            radius: parent.radius
            visible: mouseArea.containsMouse
            gradient: Gradient {
                GradientStop { position: 0.0; color: Qt.rgba(0, 1, 0.61, 0.06) }
                GradientStop { position: 1.0; color: "transparent" }
            }
        }

        // Mode icon area (keeping original image)
        BorderImage {
            id: modeIcon
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: 20 * container.width / 390
            width: parent.width * 0.5
            height: parent.width * 0.5
            source: container.source
            opacity: mouseArea.containsMouse ? 1.0 : 0.7

            Behavior on opacity {
                NumberAnimation { duration: 200 }
            }
        }

        // Mode name
        Text {
            id: text1
            anchors.top: modeIcon.bottom
            anchors.topMargin: 16 * container.width / 390
            anchors.horizontalCenter: parent.horizontalCenter
            color: mouseArea.containsMouse ? "#00FF9C" : "#e0e6ed"
            text: mode
            font.pixelSize: 36 * container.width / 390
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            font.family: "Cyber Alert"
            font.letterSpacing: 2

            Behavior on color {
                ColorAnimation { duration: 200 }
            }
        }

        // Description
        Text {
            id: text2
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: text1.bottom
            anchors.topMargin: 12 * container.width / 390
            anchors.leftMargin: 20 * container.width / 390
            anchors.rightMargin: 20 * container.width / 390
            height: 98 * container.width / 390
            color: "#6b7a8d"
            text: description
            font.pixelSize: 26 * container.width / 390
            verticalAlignment: Text.AlignTop
            horizontalAlignment: Text.AlignHCenter
            wrapMode: Text.WordWrap
            font.family: "Vipnagorgialla"
        }
    }
}
