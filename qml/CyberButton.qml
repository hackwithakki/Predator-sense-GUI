import QtQuick 2.15
import QtQuick.Controls 2.15

Item {
    id: item1
    width: 280
    height: 150

    property string displayText: "DEFAULT"

    FontLoader {
        source: "qrc:/fonts/CyberAlert-xRv8j.otf"
    }

    Rectangle {
        id: buttonBg
        anchors.fill: parent
        anchors.margins: 4
        color: mouseArea.containsMouse ? "#0d1f18" : "#12141a"
        radius: 8
        border.color: mouseArea.containsMouse ? "#00FF9C" : "#1e2330"
        border.width: mouseArea.containsMouse ? 2 : 1

        Behavior on color {
            ColorAnimation { duration: 200; easing.type: Easing.OutCubic }
        }
        Behavior on border.color {
            ColorAnimation { duration: 200; easing.type: Easing.OutCubic }
        }

        // Glow overlay on hover
        Rectangle {
            anchors.fill: parent
            radius: parent.radius
            color: "transparent"
            border.color: "#00FF9C"
            border.width: mouseArea.containsMouse ? 1 : 0
            opacity: 0.2
            anchors.margins: -2
            visible: mouseArea.containsMouse

            Behavior on opacity {
                NumberAnimation { duration: 200 }
            }
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
    }

    Text {
        id: text1
        color: mouseArea.containsMouse ? "#00FF9C" : "#e0e6ed"
        text: qsTr(displayText)
        anchors.fill: parent
        font.pixelSize: 50
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        fontSizeMode: Text.Fit
        renderType: Text.QtRendering
        font.bold: false
        font.styleName: "Regular"
        font.family: "Cyber Alert"

        Behavior on color {
            ColorAnimation { duration: 200 }
        }
    }
}
