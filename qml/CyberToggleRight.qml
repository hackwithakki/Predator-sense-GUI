import QtQuick 2.15
import QtQuick.Controls 2.15

Item {
    id: item1

    MouseArea {
        id: mouseArea2
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor

        Rectangle {
            anchors.fill: parent
            radius: 6
            color: mouseArea2.pressed ? "#0d2e1f" : (mouseArea2.containsMouse ? "#141a22" : "#12141a")
            border.color: mouseArea2.pressed ? "#00FF9C" : (mouseArea2.containsMouse ? "#2a3d4e" : "#1e2330")
            border.width: 1

            Behavior on color {
                ColorAnimation { duration: 150 }
            }
            Behavior on border.color {
                ColorAnimation { duration: 150 }
            }

            // Right rounded edge
            Rectangle {
                anchors.left: parent.left
                anchors.top: parent.top
                anchors.bottom: parent.bottom
                width: parent.width / 2
                color: parent.color

                Behavior on color {
                    ColorAnimation { duration: 150 }
                }
            }
        }

        Text {
            id: text3
            color: mouseArea2.pressed ? "#00FF9C" : (mouseArea2.containsMouse ? "#c0c8d4" : "#6b7a8d")
            text: qsTr("MAX")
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
