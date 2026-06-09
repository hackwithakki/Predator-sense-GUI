import QtQuick 2.15
import QtQuick.Controls 2.15

Item {
    property var stepsize: 0.1
    property var from: 0
    property var to: 1
    property var valueWrapper: 0.5

    signal valueChangedWrapper()

    Slider {
        id: slider
        anchors.fill: parent
        value: valueWrapper / 100
        stepSize: 0.01
        from: 0
        to: 1

        onValueChanged: {
            valueWrapper = Math.round(value * 100)
            valueChangedWrapper()
        }

        background: Item {
            width: slider.width - 40
            height: 12
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.verticalCenter: parent.verticalCenter

            // Track background
            Rectangle {
                id: trackBg
                anchors.fill: parent
                radius: 6
                color: "#1a1e28"
                border.color: "#2a3040"
                border.width: 1
            }

            // Filled portion
            Rectangle {
                width: parent.width * slider.visualPosition
                height: parent.height
                radius: 6
                gradient: Gradient {
                    orientation: Gradient.Horizontal
                    GradientStop { position: 0.0; color: "#005f3a" }
                    GradientStop { position: 0.5; color: "#00CC7A" }
                    GradientStop { position: 1.0; color: "#00FF9C" }
                }

                // Animated glow on fill
                Rectangle {
                    anchors.fill: parent
                    radius: parent.radius
                    color: "transparent"
                    border.color: "#00FF9C"
                    border.width: 1
                    opacity: 0.3
                }
            }

            // Tick marks
            Row {
                anchors.fill: parent
                spacing: (parent.width - 2) / 10

                Repeater {
                    model: 11
                    Rectangle {
                        width: 1
                        height: trackBg.height + 6
                        anchors.verticalCenter: parent.verticalCenter
                        color: "#2a3040"
                        opacity: 0.5
                    }
                }
            }
        }

        handle: Rectangle {
            id: handleRect
            x: slider.leftPadding + slider.visualPosition * (slider.availableWidth - width)
            y: slider.topPadding + slider.availableHeight / 2 - height / 2
            width: 52
            height: 36
            radius: 6
            color: slider.pressed ? "#00FF9C" : "#12141a"
            border.color: slider.pressed ? "#00FF9C" : (slider.hovered ? "#00E5A0" : "#00FF9C")
            border.width: slider.pressed ? 2 : 1

            Behavior on color {
                ColorAnimation { duration: 150 }
            }
            Behavior on border.color {
                ColorAnimation { duration: 150 }
            }

            // Outer glow when pressed
            Rectangle {
                anchors.fill: parent
                anchors.margins: -3
                radius: parent.radius + 3
                color: "transparent"
                border.color: "#00FF9C"
                border.width: slider.pressed ? 2 : 0
                opacity: 0.3

                Behavior on border.width {
                    NumberAnimation { duration: 150 }
                }
            }

            Text {
                id: text1
                color: slider.pressed ? "#0a0a0f" : "#00FF9C"
                text: qsTr("" + Math.round(slider.value * 100))
                anchors.verticalCenter: parent.verticalCenter
                font.pixelSize: 16
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                anchors.horizontalCenter: parent.horizontalCenter
                font.family: "Cyber Alert"

                Behavior on color {
                    ColorAnimation { duration: 150 }
                }
            }
        }
    }
}
