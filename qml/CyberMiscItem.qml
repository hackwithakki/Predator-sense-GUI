import QtQuick 2.15
import QtQuick.Controls 2.15

Item {
    id: item1
    width: 369
    height: 261

    property string heading: ""
    property string description: ""
    property bool active: false
    signal stateChangedWrapper()

    Rectangle {
        id: cardBg
        anchors.fill: parent
        anchors.margins: 4
        radius: 12
        color: "#12141a"
        border.color: mouseArea.containsMouse ? "#2a3d4e" : "#1e2330"
        border.width: 1

        Behavior on border.color {
            ColorAnimation { duration: 200 }
        }

        // Hover overlay
        Rectangle {
            anchors.fill: parent
            radius: parent.radius
            visible: mouseArea.containsMouse
            gradient: Gradient {
                GradientStop { position: 0.0; color: Qt.rgba(0, 1, 0.61, 0.02) }
                GradientStop { position: 1.0; color: "transparent" }
            }
        }

        MouseArea {
            id: mouseArea
            anchors.fill: parent
            hoverEnabled: true
        }

        // Top accent line
        Rectangle {
            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter
            width: parent.width * 0.25
            height: 2
            radius: 1
            color: active ? "#00FF9C" : "#1e2330"
            opacity: active ? 0.8 : 0.4

            Behavior on color {
                ColorAnimation { duration: 300 }
            }
        }

        // Heading
        Text {
            id: text1
            height: 44
            color: "#00FF9C"
            text: heading
            anchors.left: cyberToggleButton.left
            anchors.right: cyberToggleButton.right
            anchors.top: parent.top
            font.pixelSize: 22 * parent.height / 261
            horizontalAlignment: Text.AlignLeft
            verticalAlignment: Text.AlignVCenter
            font.family: "Cyber Alert"
            font.letterSpacing: 1
            anchors.topMargin: 24 * parent.height / 261
        }

        // Toggle switch
        CyberToggleButton {
            id: cyberToggleButton
            width: parent.width - 40 * parent.height / 261
            height: 42 * parent.height / 261
            anchors.horizontalCenterOffset: - 5 * parent.height / 261
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: text1.bottom
            anchors.topMargin: 16 * parent.height / 261
            active: item1.active

            onClickedWrapper: {
                item1.active = cyberToggleButton.active
                stateChangedWrapper()
            }
        }

        // Description
        Text {
            id: text2
            anchors.top: cyberToggleButton.bottom
            anchors.left: cyberToggleButton.left
            anchors.right: cyberToggleButton.right
            anchors.topMargin: 16 * parent.height / 261

            height: 80 * parent.height / 261
            color: "#6b7a8d"
            text: description
            font.pixelSize: 15 * parent.height / 261
            wrapMode: Text.WordWrap
            font.family: "Vipnagorgialla"
            lineHeight: 1.3
        }
    }
}
