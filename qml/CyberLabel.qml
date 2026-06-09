import QtQuick 2.15
import QtQuick.Controls 2.15

Item {
    width: 320
    height: 150

    property int temperature: 0

    Rectangle {
        id: labelBg
        anchors.fill: parent
        anchors.margins: 4
        color: "#12141a"
        radius: 10
        border.color: temperature > 80 ? "#FF3B5C" : "#1e2330"
        border.width: 1

        // Inner subtle gradient overlay
        Rectangle {
            anchors.fill: parent
            radius: parent.radius
            gradient: Gradient {
                GradientStop { position: 0.0; color: Qt.rgba(0, 1, 0.61, 0.03) }
                GradientStop { position: 1.0; color: "transparent" }
            }
        }

        // Temperature value
        Text {
            id: tempText
            color: temperature > 80 ? "#FF3B5C" : "#00FF9C"
            text: temperature + "°"
            font.pixelSize: 64
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            anchors.centerIn: parent
            anchors.horizontalCenterOffset: -12
            font.family: "Cyber Alert"

            Behavior on color {
                ColorAnimation { duration: 500 }
            }
        }

        // Unit label
        Text {
            text: "C"
            color: "#6b7a8d"
            font.pixelSize: 28
            font.family: "Cyber Alert"
            anchors.left: tempText.right
            anchors.top: tempText.top
            anchors.topMargin: 8
            anchors.leftMargin: 2
        }

        // Top accent line
        Rectangle {
            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter
            width: parent.width * 0.4
            height: 2
            radius: 1
            color: temperature > 80 ? "#FF3B5C" : "#00FF9C"
            opacity: 0.6
        }
    }
}
