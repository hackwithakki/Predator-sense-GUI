import QtQuick
import "modules"

Item {

    property int level: 0

    // Animated arc ring (Canvas)
    Canvas {
        id: arcRing
        anchors.fill: parent
        anchors.margins: -8
        property real animatedLevel: level

        Behavior on animatedLevel {
            NumberAnimation { duration: 800; easing.type: Easing.OutCubic }
        }

        onAnimatedLevelChanged: requestPaint()

        onPaint: {
            var ctx = getContext("2d");
            var w = width, h = height;
            var cx = w / 2, cy = h / 2;
            var r = Math.min(cx, cy) - 4;
            ctx.clearRect(0, 0, w, h);

            // Background arc (full circle, dim)
            ctx.beginPath();
            ctx.arc(cx, cy, r, 0, 2 * Math.PI);
            ctx.strokeStyle = "#1e2330";
            ctx.lineWidth = 3;
            ctx.stroke();

            // Active arc based on level
            if (animatedLevel > 0) {
                var startAngle = -Math.PI / 2;
                var endAngle = startAngle + (2 * Math.PI * Math.min(animatedLevel, 5000) / 5000);
                ctx.beginPath();
                ctx.arc(cx, cy, r, startAngle, endAngle);
                ctx.strokeStyle = "#00FF9C";
                ctx.lineWidth = 3;
                ctx.lineCap = "round";
                ctx.stroke();
            }
        }
    }

    EllipseItem {
        id: ellipse
        width: parent.width
        height: parent.height
        scale: 1
        strokeStyle: 0
        fillColor: "#0a0a0f"
        anchors.horizontalCenter: parent.horizontalCenter

        BorderImage {
            id: fan
            source: "qrc:/images/turbine.png"
            width: parent.width
            height: parent.height
            x: 6
            y: 0
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.horizontalCenterOffset: 0
            opacity: 0.7

            RotationAnimation on rotation {
                from: 0
                to: 360 / 6
                duration: 4000 / 6 - Math.floor(3000 / 6 * level / 100)
                loops: Animation.Infinite
                running: true
            }
        }
    }

    EllipseItem {
        id: ellipse1
        width: 225
        height: 225
        fillColor: "#12141a"
        strokeStyle: 0
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.verticalCenter: parent.verticalCenter

        // Inner border ring
        Rectangle {
            anchors.fill: parent
            radius: width / 2
            color: "transparent"
            border.color: "#1e2330"
            border.width: 1
        }

        // RPM value
        Text {
            id: text1
            width: 167
            height: 100
            color: "#00FF9C"
            text: level
            font.pixelSize: 50
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignBottom
            font.family: "Cyber Alert"
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: 50
        }

        // RPM label
        Text {
            text: "RPM"
            color: "#6b7a8d"
            font.pixelSize: 14
            font.family: "Vipnagorgialla"
            font.letterSpacing: 4
            horizontalAlignment: Text.AlignHCenter
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: text1.bottom
            anchors.topMargin: 2
        }
    }
}
