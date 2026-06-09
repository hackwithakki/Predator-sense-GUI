import QtQuick 2.15
import QtQuick.Controls 2.15

Item {
    width: 280
    height: parent ? parent.height : 800

    // Dark sidebar panel
    Rectangle {
        id: sidebarBg
        anchors.fill: parent
        color: "#0e1016"

        // Right edge border line
        Rectangle {
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.bottom: parent.bottom
            width: 1
            color: "#1e2330"
        }

        // Predator branding header — responsive sizing
        Item {
            id: brandingArea
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            height: 80
            anchors.topMargin: 10

            Text {
                id: brandTitle
                text: "PREDATOR"
                color: "#00FF9C"
                font.pixelSize: Math.min(22, parent.width * 0.09)
                font.family: "Cyber Alert"
                font.letterSpacing: 4
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.top
                anchors.topMargin: 12
            }

            Text {
                text: "SENSE"
                color: "#6b7a8d"
                font.pixelSize: Math.min(13, parent.width * 0.05)
                font.family: "Cyber Alert"
                font.letterSpacing: 8
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: brandTitle.bottom
                anchors.topMargin: 2
            }

            // Accent line under branding
            Rectangle {
                anchors.bottom: parent.bottom
                anchors.horizontalCenter: parent.horizontalCenter
                width: parent.width * 0.6
                height: 2
                radius: 1

                gradient: Gradient {
                    orientation: Gradient.Horizontal
                    GradientStop { position: 0.0; color: "transparent" }
                    GradientStop { position: 0.3; color: "#00FF9C" }
                    GradientStop { position: 0.7; color: "#00FF9C" }
                    GradientStop { position: 1.0; color: "transparent" }
                }

                SequentialAnimation on opacity {
                    loops: Animation.Infinite
                    NumberAnimation { from: 0.6; to: 1.0; duration: 2000; easing.type: Easing.InOutSine }
                    NumberAnimation { from: 1.0; to: 0.6; duration: 2000; easing.type: Easing.InOutSine }
                }
            }
        }
    }
}
