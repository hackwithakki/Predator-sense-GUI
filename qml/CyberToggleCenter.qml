import QtQuick 2.15
import QtQuick.Controls 2.15

Item {
    id: item1

    MouseArea {
        id: mouseArea1
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor

        Rectangle {
            anchors.fill: parent
            radius: 0
            color: mouseArea1.pressed ? "#0d2e1f" : (mouseArea1.containsMouse ? "#141a22" : "#12141a")
            border.color: mouseArea1.pressed ? "#00FF9C" : (mouseArea1.containsMouse ? "#2a3d4e" : "#1e2330")
            border.width: 1

            Behavior on color {
                ColorAnimation { duration: 150 }
            }
            Behavior on border.color {
                ColorAnimation { duration: 150 }
            }
        }

        Text {
            id: text2
            color: mouseArea1.pressed ? "#00FF9C" : (mouseArea1.containsMouse ? "#c0c8d4" : "#6b7a8d")
            text: qsTr("AUTO")
            font.pixelSize: 30
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: 0
            font.family: "Vipnagorgialla"

            Behavior on color {
                ColorAnimation { duration: 150 }
            }
        }
    }
}
