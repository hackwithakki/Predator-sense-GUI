import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 6.0

Item {
    id: item1
    width: 581
    height: 81

    property bool active: false
    signal clickedWrapper()

    Rectangle {
        id: toggleTrack
        anchors.fill: parent
        anchors.margins: 2
        radius: 6
        color: "#12141a"
        border.color: "#1e2330"
        border.width: 1

        // Sliding indicator background
        Rectangle {
            id: slideIndicator
            x: active ? parent.width / 2 : 0
            width: parent.width / 2
            height: parent.height
            radius: parent.radius
            color: active ? "#0d2e1f" : "#1a1520"
            border.color: active ? "#00FF9C" : "#3a2040"
            border.width: 1

            Behavior on x {
                NumberAnimation { duration: 250; easing.type: Easing.InOutCubic }
            }
            Behavior on color {
                ColorAnimation { duration: 250 }
            }
            Behavior on border.color {
                ColorAnimation { duration: 250 }
            }

            // Glow line at top
            Rectangle {
                anchors.top: parent.top
                anchors.horizontalCenter: parent.horizontalCenter
                width: parent.width * 0.6
                height: 2
                radius: 1
                color: active ? "#00FF9C" : "#6b3060"
                opacity: 0.6

                Behavior on color {
                    ColorAnimation { duration: 250 }
                }
            }
        }

        RowLayout {
            id: rowLayout
            anchors.fill: parent
            spacing: 0

            MouseArea {
                id: leftButton
                Layout.fillHeight: true
                Layout.fillWidth: true
                cursorShape: Qt.PointingHandCursor

                onClicked: {
                    active = false
                    clickedWrapper()
                }

                Text {
                    id: text1
                    color: !active ? "#FF3B5C" : "#6b7a8d"
                    text: qsTr("OFF")
                    anchors.fill: parent
                    font.family: "Vipnagorgialla"
                    font.pixelSize: 24 * item1.width / 581
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    font.bold: !active

                    Behavior on color {
                        ColorAnimation { duration: 250 }
                    }
                }
            }

            MouseArea {
                id: rightButton
                Layout.fillHeight: true
                Layout.fillWidth: true
                cursorShape: Qt.PointingHandCursor

                onClicked: {
                    active = true
                    clickedWrapper()
                }

                Text {
                    id: text2
                    color: active ? "#00FF9C" : "#6b7a8d"
                    text: qsTr("ON")
                    anchors.fill: parent
                    font.family: "Vipnagorgialla"
                    font.pixelSize: 24 * item1.width / 581
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    font.bold: active

                    Behavior on color {
                        ColorAnimation { duration: 250 }
                    }
                }
            }
        }
    }
}
