import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: keyboardPage
    anchors.fill: parent

    // --- Zone color properties (hex strings without '#') ---
    property string zone1Color: "00008B"
    property string zone2Color: "C11C84"
    property string zone3Color: "008000"
    property string zone4Color: "FF0000"
    property int brightness: 100

    // --- Helper: hex string to QML color ---
    function hexToColor(hex) {
        return "#" + hex;
    }

    // --- Helper: color to hex string (no '#') ---
    function colorToHex(c) {
        var r = Math.round(c.r * 255).toString(16).toUpperCase();
        var g = Math.round(c.g * 255).toString(16).toUpperCase();
        var b = Math.round(c.b * 255).toString(16).toUpperCase();
        if (r.length < 2) r = "0" + r;
        if (g.length < 2) g = "0" + g;
        if (b.length < 2) b = "0" + b;
        return r + g + b;
    }

    // --- Helper: validate hex string ---
    function isValidHex(hex) {
        return /^[0-9A-Fa-f]{6}$/.test(hex);
    }

    // --- Apply per-zone colors ---
    function applyPerZone() {
        var cmd = "echo " + zone1Color + "," + zone2Color + "," + zone3Color + "," + zone4Color + "," + brightness +
                  " | tee /sys/module/linuwu_sense/drivers/platform:acer-wmi/acer-wmi/four_zoned_kb/per_zone_mode";
        rgbController.setRgb(cmd);
    }

    // --- Color picker popup state ---
    property int activeZone: -1  // which zone (1-4) the picker is editing

    // --- HSV to RGB helper ---
    function hsvToColor(h, s, v) {
        var c = v * s;
        var x = c * (1 - Math.abs(((h / 60) % 2) - 1));
        var m = v - c;
        var r1, g1, b1;
        if (h < 60)       { r1 = c; g1 = x; b1 = 0; }
        else if (h < 120) { r1 = x; g1 = c; b1 = 0; }
        else if (h < 180) { r1 = 0; g1 = c; b1 = x; }
        else if (h < 240) { r1 = 0; g1 = x; b1 = c; }
        else if (h < 300) { r1 = x; g1 = 0; b1 = c; }
        else              { r1 = c; g1 = 0; b1 = x; }
        return Qt.rgba(r1 + m, g1 + m, b1 + m, 1.0);
    }

    // --- RGB to HSV helper ---
    function colorToHsv(col) {
        var r = col.r, g = col.g, b = col.b;
        var mx = Math.max(r, g, b), mn = Math.min(r, g, b);
        var d = mx - mn;
        var h = 0, s = 0, v = mx;
        if (d > 0.00001) {
            s = d / mx;
            if (mx === r)      h = 60 * (((g - b) / d) % 6);
            else if (mx === g) h = 60 * (((b - r) / d) + 2);
            else               h = 60 * (((r - g) / d) + 4);
            if (h < 0) h += 360;
        }
        return { h: h, s: s, v: v };
    }

    ScrollView {
        anchors.fill: parent
        contentWidth: availableWidth
        clip: true

        Flickable {
            contentHeight: mainColumn.height + 40
            boundsBehavior: Flickable.StopAtBounds

            ColumnLayout {
                id: mainColumn
                width: parent.width
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: 24

                // =============================================
                // TITLE
                // =============================================
                Text {
                    text: "4-ZONE RGB CUSTOMIZATION"
                    color: "#00FF9C"
                    font.pixelSize: 28
                    font.bold: true
                    font.family: "Cyber Alert"
                    font.letterSpacing: 2
                    Layout.alignment: Qt.AlignHCenter
                    Layout.topMargin: 20
                }

                // =============================================
                // CUSTOM COLOR SECTION
                // =============================================
                Rectangle {
                    Layout.alignment: Qt.AlignHCenter
                    Layout.preferredWidth: Math.min(parent.width - 40, 700)
                    Layout.preferredHeight: zoneGrid.implicitHeight + 40
                    color: "#12141a"
                    radius: 12
                    border.color: "#1e2330"
                    border.width: 1

                    // Top accent line
                    Rectangle {
                        anchors.top: parent.top
                        anchors.horizontalCenter: parent.horizontalCenter
                        width: parent.width * 0.3
                        height: 2
                        radius: 1
                        color: "#00FF9C"
                        opacity: 0.5
                    }

                    GridLayout {
                        id: zoneGrid
                        anchors.centerIn: parent
                        anchors.margins: 20
                        columns: 4
                        columnSpacing: 16
                        rowSpacing: 12

                        // Zone labels
                        Repeater {
                            model: ["ZONE 1", "ZONE 2", "ZONE 3", "ZONE 4"]
                            Text {
                                text: modelData
                                color: "#00FF9C"
                                font.pixelSize: 14
                                font.bold: true
                                font.family: "Cyber Alert"
                                font.letterSpacing: 1
                                horizontalAlignment: Text.AlignHCenter
                                Layout.alignment: Qt.AlignHCenter
                                Layout.preferredWidth: 130
                            }
                        }

                        // Color swatches (clickable)
                        Repeater {
                            model: [
                                { zone: 1, color: zone1Color },
                                { zone: 2, color: zone2Color },
                                { zone: 3, color: zone3Color },
                                { zone: 4, color: zone4Color }
                            ]
                            delegate: Rectangle {
                                Layout.preferredWidth: 130
                                Layout.preferredHeight: 80
                                radius: 8
                                color: hexToColor(modelData.color)
                                border.color: (activeZone === modelData.zone && colorPickerPopup.visible) ? "#ffffff" : "#2a3040"
                                border.width: (activeZone === modelData.zone && colorPickerPopup.visible) ? 3 : 2

                                // Checkerboard pattern for dark colors
                                Rectangle {
                                    anchors.fill: parent
                                    radius: parent.radius
                                    color: "transparent"
                                    border.color: Qt.rgba(1,1,1,0.1)
                                    border.width: 1
                                }

                                // Glow effect on hover
                                Rectangle {
                                    anchors.fill: parent
                                    radius: parent.radius
                                    color: "transparent"
                                    border.color: hexToColor(modelData.color)
                                    border.width: swatchMa.containsMouse ? 3 : 0
                                    opacity: 0.6
                                    Behavior on border.width { NumberAnimation { duration: 150 } }
                                }

                                Text {
                                    anchors.centerIn: parent
                                    text: "⬤"
                                    font.pixelSize: 20
                                    color: Qt.rgba(1,1,1,0.3)
                                    visible: swatchMa.containsMouse
                                }

                                MouseArea {
                                    id: swatchMa
                                    anchors.fill: parent
                                    hoverEnabled: true
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked: {
                                        activeZone = modelData.zone;
                                        var currentHex;
                                        if (modelData.zone === 1) currentHex = zone1Color;
                                        else if (modelData.zone === 2) currentHex = zone2Color;
                                        else if (modelData.zone === 3) currentHex = zone3Color;
                                        else currentHex = zone4Color;
                                        var col = hexToColor(currentHex);
                                        var hsv = colorToHsv(Qt.color(col));
                                        pickerHue = hsv.h;
                                        pickerSat = hsv.s;
                                        pickerVal = hsv.v;
                                        hexInput.text = currentHex;
                                        colorPickerPopup.visible = true;
                                    }
                                }
                            }
                        }

                        // Hex code inputs
                        Repeater {
                            model: [
                                { zone: 1, color: zone1Color },
                                { zone: 2, color: zone2Color },
                                { zone: 3, color: zone3Color },
                                { zone: 4, color: zone4Color }
                            ]
                            delegate: Rectangle {
                                Layout.preferredWidth: 130
                                Layout.preferredHeight: 36
                                color: "#0a0a0f"
                                radius: 6
                                border.color: "#1e2330"
                                border.width: 1

                                RowLayout {
                                    anchors.fill: parent
                                    anchors.margins: 4
                                    spacing: 2

                                    Text {
                                        text: "#"
                                        color: "#00FF9C"
                                        font.pixelSize: 14
                                        font.bold: true
                                        Layout.alignment: Qt.AlignVCenter
                                    }

                                    TextInput {
                                        id: zoneHexInput
                                        text: modelData.color
                                        color: "#e0e6ed"
                                        font.pixelSize: 14
                                        font.family: "monospace"
                                        maximumLength: 6
                                        Layout.fillWidth: true
                                        Layout.alignment: Qt.AlignVCenter
                                        inputMethodHints: Qt.ImhNoPredictiveText
                                        validator: RegularExpressionValidator { regularExpression: /[0-9A-Fa-f]{0,6}/ }

                                        onTextChanged: {
                                            if (isValidHex(text)) {
                                                var upper = text.toUpperCase();
                                                if (modelData.zone === 1) zone1Color = upper;
                                                else if (modelData.zone === 2) zone2Color = upper;
                                                else if (modelData.zone === 3) zone3Color = upper;
                                                else zone4Color = upper;
                                            }
                                        }

                                        onEditingFinished: {
                                            if (isValidHex(text)) {
                                                text = text.toUpperCase();
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }

                // =============================================
                // BRIGHTNESS SLIDER
                // =============================================
                Rectangle {
                    Layout.alignment: Qt.AlignHCenter
                    Layout.preferredWidth: Math.min(parent.width - 40, 700)
                    Layout.preferredHeight: 80
                    color: "#12141a"
                    radius: 12
                    border.color: "#1e2330"
                    border.width: 1

                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: 16
                        spacing: 16

                        Text {
                            text: "BRIGHTNESS"
                            color: "#00FF9C"
                            font.pixelSize: 14
                            font.bold: true
                            font.family: "Cyber Alert"
                            font.letterSpacing: 1
                            Layout.alignment: Qt.AlignVCenter
                        }

                        Slider {
                            id: brightnessSlider
                            Layout.fillWidth: true
                            Layout.alignment: Qt.AlignVCenter
                            from: 0
                            to: 100
                            value: brightness
                            stepSize: 1

                            onValueChanged: {
                                brightness = Math.round(value);
                            }

                            background: Rectangle {
                                x: brightnessSlider.leftPadding
                                y: brightnessSlider.topPadding + brightnessSlider.availableHeight / 2 - height / 2
                                width: brightnessSlider.availableWidth
                                height: 8
                                radius: 4
                                color: "#1a1e28"
                                border.color: "#2a3040"

                                Rectangle {
                                    width: brightnessSlider.visualPosition * parent.width
                                    height: parent.height
                                    radius: 4
                                    gradient: Gradient {
                                        orientation: Gradient.Horizontal
                                        GradientStop { position: 0.0; color: "#005f3a" }
                                        GradientStop { position: 1.0; color: "#00FF9C" }
                                    }
                                }
                            }

                            handle: Rectangle {
                                x: brightnessSlider.leftPadding + brightnessSlider.visualPosition * (brightnessSlider.availableWidth - width)
                                y: brightnessSlider.topPadding + brightnessSlider.availableHeight / 2 - height / 2
                                width: 22
                                height: 22
                                radius: 11
                                color: "#00FF9C"
                                border.color: "#c0ffe0"
                                border.width: 2

                                Behavior on x { NumberAnimation { duration: 50 } }
                            }
                        }

                        Text {
                            text: brightness + "%"
                            color: "#e0e6ed"
                            font.pixelSize: 16
                            font.bold: true
                            Layout.alignment: Qt.AlignVCenter
                            Layout.preferredWidth: 50
                            horizontalAlignment: Text.AlignRight
                        }
                    }
                }

                // =============================================
                // APPLY BUTTON
                // =============================================
                Rectangle {
                    Layout.alignment: Qt.AlignHCenter
                    Layout.preferredWidth: 240
                    Layout.preferredHeight: 50
                    radius: 8
                    color: applyMa.containsMouse ? "#00CC7A" : "#0d2e1f"
                    border.color: "#00FF9C"
                    border.width: applyMa.containsMouse ? 2 : 1

                    Behavior on color { ColorAnimation { duration: 150 } }

                    // Glow
                    Rectangle {
                        anchors.fill: parent
                        anchors.margins: -2
                        radius: parent.radius + 2
                        color: "transparent"
                        border.color: "#00FF9C"
                        border.width: applyMa.containsMouse ? 1 : 0
                        opacity: 0.3
                    }

                    Text {
                        anchors.centerIn: parent
                        text: "APPLY CUSTOM COLORS"
                        color: applyMa.containsMouse ? "#0a0a0f" : "#00FF9C"
                        font.pixelSize: 16
                        font.bold: true
                        font.family: "Cyber Alert"
                        font.letterSpacing: 1

                        Behavior on color { ColorAnimation { duration: 150 } }
                    }

                    MouseArea {
                        id: applyMa
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: applyPerZone()
                    }
                }

                // =============================================
                // PREVIEW BAR
                // =============================================
                Rectangle {
                    Layout.alignment: Qt.AlignHCenter
                    Layout.preferredWidth: Math.min(parent.width - 40, 700)
                    Layout.preferredHeight: 40
                    radius: 8
                    color: "transparent"
                    border.color: "#1e2330"
                    border.width: 1
                    clip: true

                    Row {
                        anchors.fill: parent

                        Rectangle {
                            width: parent.width / 4
                            height: parent.height
                            color: hexToColor(zone1Color)
                            opacity: brightness / 100.0
                            radius: parent.parent.radius
                            Rectangle {
                                anchors.right: parent.right
                                width: parent.width / 2
                                height: parent.height
                                color: parent.color
                                opacity: 1.0
                            }
                        }
                        Rectangle {
                            width: parent.width / 4
                            height: parent.height
                            color: hexToColor(zone2Color)
                            opacity: brightness / 100.0
                        }
                        Rectangle {
                            width: parent.width / 4
                            height: parent.height
                            color: hexToColor(zone3Color)
                            opacity: brightness / 100.0
                        }
                        Rectangle {
                            width: parent.width / 4
                            height: parent.height
                            color: hexToColor(zone4Color)
                            opacity: brightness / 100.0
                            radius: parent.parent.radius
                            Rectangle {
                                anchors.left: parent.left
                                width: parent.width / 2
                                height: parent.height
                                color: parent.color
                                opacity: 1.0
                            }
                        }
                    }

                    Text {
                        anchors.centerIn: parent
                        text: "KEYBOARD PREVIEW"
                        color: Qt.rgba(1,1,1,0.5)
                        font.pixelSize: 11
                        font.bold: true
                        font.family: "Cyber Alert"
                        font.letterSpacing: 2
                    }
                }

                // =============================================
                // SEPARATOR
                // =============================================
                Rectangle {
                    Layout.alignment: Qt.AlignHCenter
                    Layout.preferredWidth: Math.min(parent.width - 80, 600)
                    Layout.preferredHeight: 1
                    Layout.topMargin: 8
                    Layout.bottomMargin: 8

                    gradient: Gradient {
                        orientation: Gradient.Horizontal
                        GradientStop { position: 0.0; color: "transparent" }
                        GradientStop { position: 0.3; color: "#1e2330" }
                        GradientStop { position: 0.7; color: "#1e2330" }
                        GradientStop { position: 1.0; color: "transparent" }
                    }
                }

                // =============================================
                // PRESETS SECTION TITLE
                // =============================================
                Text {
                    text: "EFFECT PRESETS"
                    color: "#6b7a8d"
                    font.pixelSize: 18
                    font.bold: true
                    font.family: "Cyber Alert"
                    font.letterSpacing: 2
                    Layout.alignment: Qt.AlignHCenter
                }

                // =============================================
                // PRESET EFFECT BUTTONS
                // =============================================
                RowLayout {
                    Layout.alignment: Qt.AlignHCenter
                    spacing: 16

                    // CYAN STATIC
                    Rectangle {
                        Layout.preferredWidth: 200
                        Layout.preferredHeight: 50
                        radius: 8
                        color: cyanMa.containsMouse ? Qt.rgba(0, 1, 1, 0.15) : "#12141a"
                        border.color: "#00FFFF"
                        border.width: cyanMa.containsMouse ? 2 : 1
                        Behavior on color { ColorAnimation { duration: 150 } }

                        Text {
                            anchors.centerIn: parent
                            text: "CYAN STATIC"
                            color: "#00FFFF"
                            font.pixelSize: 13
                            font.bold: true
                            font.family: "Cyber Alert"
                            font.letterSpacing: 1
                        }

                        MouseArea {
                            id: cyanMa
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: {
                                rgbController.setRgb("echo 00FFFF,00FFFF,00FFFF,00FFFF,100 | tee /sys/module/linuwu_sense/drivers/platform:acer-wmi/acer-wmi/four_zoned_kb/per_zone_mode");
                            }
                        }
                    }

                    // RAINBOW WAVE
                    Rectangle {
                        Layout.preferredWidth: 200
                        Layout.preferredHeight: 50
                        radius: 8
                        color: rainbowMa.containsMouse ? Qt.rgba(0.5, 0.2, 0.8, 0.15) : "#12141a"
                        border.color: "#ff6ec7"
                        border.width: rainbowMa.containsMouse ? 2 : 1
                        Behavior on color { ColorAnimation { duration: 150 } }

                        Text {
                            anchors.centerIn: parent
                            text: "RAINBOW WAVE"
                            color: "#ff6ec7"
                            font.pixelSize: 13
                            font.bold: true
                            font.family: "Cyber Alert"
                            font.letterSpacing: 1
                        }

                        MouseArea {
                            id: rainbowMa
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: {
                                rgbController.setRgb("echo 3,5,100,2,0,0,0 | tee /sys/module/linuwu_sense/drivers/platform:acer-wmi/acer-wmi/four_zoned_kb/four_zone_mode");
                            }
                        }
                    }

                    // RED BREATHING
                    Rectangle {
                        Layout.preferredWidth: 200
                        Layout.preferredHeight: 50
                        radius: 8
                        color: breathMa.containsMouse ? Qt.rgba(1, 0, 0, 0.15) : "#12141a"
                        border.color: "#ff3333"
                        border.width: breathMa.containsMouse ? 2 : 1
                        Behavior on color { ColorAnimation { duration: 150 } }

                        Text {
                            anchors.centerIn: parent
                            text: "RED BREATHING"
                            color: "#ff3333"
                            font.pixelSize: 13
                            font.bold: true
                            font.family: "Cyber Alert"
                            font.letterSpacing: 1
                        }

                        MouseArea {
                            id: breathMa
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: {
                                rgbController.setRgb("echo 1,5,100,1,255,0,0 | tee /sys/module/linuwu_sense/drivers/platform:acer-wmi/acer-wmi/four_zoned_kb/four_zone_mode");
                            }
                        }
                    }
                }

                // Bottom spacer
                Item {
                    Layout.preferredHeight: 20
                }
            }
        }
    }

    // =========================================================
    // COLOR PICKER POPUP (overlay)
    // =========================================================
    property real pickerHue: 0
    property real pickerSat: 1.0
    property real pickerVal: 1.0

    Rectangle {
        id: colorPickerPopup
        visible: false
        anchors.centerIn: parent
        width: 380
        height: 460
        radius: 16
        color: "#12141a"
        border.color: "#00FF9C"
        border.width: 2
        z: 100

        // Top glow line
        Rectangle {
            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter
            width: parent.width * 0.4
            height: 2
            radius: 1
            color: "#00FF9C"
            opacity: 0.8
        }

        // Dim background
        Rectangle {
            parent: keyboardPage
            anchors.fill: parent
            color: Qt.rgba(0, 0, 0, 0.7)
            visible: colorPickerPopup.visible
            z: 99

            MouseArea {
                anchors.fill: parent
                onClicked: colorPickerPopup.visible = false
            }
        }

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 20
            spacing: 14

            // Title
            Text {
                text: "PICK COLOR — ZONE " + activeZone
                color: "#00FF9C"
                font.pixelSize: 18
                font.bold: true
                font.family: "Cyber Alert"
                font.letterSpacing: 1
                Layout.alignment: Qt.AlignHCenter
            }

            // ---- HUE / SATURATION CANVAS ----
            Rectangle {
                Layout.preferredWidth: 300
                Layout.preferredHeight: 200
                Layout.alignment: Qt.AlignHCenter
                radius: 8
                clip: true
                color: "transparent"
                border.color: "#1e2330"
                border.width: 1

                Canvas {
                    id: svCanvas
                    anchors.fill: parent
                    property real hue: pickerHue

                    onHueChanged: requestPaint()

                    onPaint: {
                        var ctx = getContext("2d");
                        var w = width, h = height;

                        var hueCol = keyboardPage.hsvToColor(hue, 1.0, 1.0);
                        var grad1 = ctx.createLinearGradient(0, 0, w, 0);
                        grad1.addColorStop(0, "#FFFFFF");
                        grad1.addColorStop(1, hueCol.toString());
                        ctx.fillStyle = grad1;
                        ctx.fillRect(0, 0, w, h);

                        var grad2 = ctx.createLinearGradient(0, 0, 0, h);
                        grad2.addColorStop(0, "rgba(0,0,0,0)");
                        grad2.addColorStop(1, "rgba(0,0,0,1)");
                        ctx.fillStyle = grad2;
                        ctx.fillRect(0, 0, w, h);
                    }

                    MouseArea {
                        anchors.fill: parent
                        preventStealing: true
                        function updateSV(mx, my) {
                            var s = Math.max(0, Math.min(1, mx / svCanvas.width));
                            var v = Math.max(0, Math.min(1, 1 - my / svCanvas.height));
                            pickerSat = s;
                            pickerVal = v;
                            updateHexFromPicker();
                        }
                        onPressed: function(mouse) { updateSV(mouse.x, mouse.y); }
                        onPositionChanged: function(mouse) { updateSV(mouse.x, mouse.y); }
                    }

                    // Crosshair indicator
                    Rectangle {
                        x: pickerSat * svCanvas.width - 8
                        y: (1 - pickerVal) * svCanvas.height - 8
                        width: 16
                        height: 16
                        radius: 8
                        color: "transparent"
                        border.color: "white"
                        border.width: 2

                        Rectangle {
                            anchors.centerIn: parent
                            width: 10
                            height: 10
                            radius: 5
                            color: keyboardPage.hsvToColor(pickerHue, pickerSat, pickerVal)
                            border.color: "black"
                            border.width: 1
                        }
                    }
                }
            }

            // ---- HUE SLIDER ----
            Rectangle {
                Layout.preferredWidth: 300
                Layout.preferredHeight: 24
                Layout.alignment: Qt.AlignHCenter
                radius: 12
                clip: true

                gradient: Gradient {
                    orientation: Gradient.Horizontal
                    GradientStop { position: 0.0;    color: "#FF0000" }
                    GradientStop { position: 0.167;  color: "#FFFF00" }
                    GradientStop { position: 0.333;  color: "#00FF00" }
                    GradientStop { position: 0.5;    color: "#00FFFF" }
                    GradientStop { position: 0.667;  color: "#0000FF" }
                    GradientStop { position: 0.833;  color: "#FF00FF" }
                    GradientStop { position: 1.0;    color: "#FF0000" }
                }

                MouseArea {
                    anchors.fill: parent
                    preventStealing: true
                    function updateH(mx) {
                        pickerHue = Math.max(0, Math.min(359.99, (mx / parent.width) * 360));
                        updateHexFromPicker();
                    }
                    onPressed: function(mouse) { updateH(mouse.x); }
                    onPositionChanged: function(mouse) { updateH(mouse.x); }
                }

                // Hue indicator
                Rectangle {
                    x: (pickerHue / 360) * parent.width - 4
                    y: 0
                    width: 8
                    height: parent.height
                    radius: 4
                    color: "white"
                    border.color: "#0a0a0f"
                    border.width: 2
                }
            }

            // ---- SELECTED COLOR PREVIEW + HEX INPUT ----
            RowLayout {
                Layout.alignment: Qt.AlignHCenter
                spacing: 12

                Rectangle {
                    width: 48
                    height: 48
                    radius: 8
                    color: keyboardPage.hsvToColor(pickerHue, pickerSat, pickerVal)
                    border.color: "#1e2330"
                    border.width: 2
                }

                Rectangle {
                    width: 140
                    height: 48
                    radius: 8
                    color: "#0a0a0f"
                    border.color: "#1e2330"
                    border.width: 1

                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: 8
                        spacing: 4

                        Text {
                            text: "#"
                            color: "#00FF9C"
                            font.pixelSize: 18
                            font.bold: true
                            Layout.alignment: Qt.AlignVCenter
                        }

                        TextInput {
                            id: hexInput
                            color: "#e0e6ed"
                            font.pixelSize: 18
                            font.family: "monospace"
                            maximumLength: 6
                            Layout.fillWidth: true
                            Layout.alignment: Qt.AlignVCenter
                            inputMethodHints: Qt.ImhNoPredictiveText
                            validator: RegularExpressionValidator { regularExpression: /[0-9A-Fa-f]{0,6}/ }

                            onTextChanged: {
                                if (isValidHex(text)) {
                                    var col = Qt.color("#" + text);
                                    var hsv = colorToHsv(col);
                                    if (Math.abs(hsv.h - pickerHue) > 1 ||
                                        Math.abs(hsv.s - pickerSat) > 0.01 ||
                                        Math.abs(hsv.v - pickerVal) > 0.01) {
                                        pickerHue = hsv.h;
                                        pickerSat = hsv.s;
                                        pickerVal = hsv.v;
                                    }
                                }
                            }
                        }
                    }
                }
            }

            // ---- OK / CANCEL BUTTONS ----
            RowLayout {
                Layout.alignment: Qt.AlignHCenter
                spacing: 20

                Rectangle {
                    width: 120
                    height: 42
                    radius: 8
                    color: okMa.containsMouse ? "#00CC7A" : "#0d2e1f"
                    border.color: "#00FF9C"
                    border.width: 1
                    Behavior on color { ColorAnimation { duration: 120 } }

                    Text {
                        anchors.centerIn: parent
                        text: "OK"
                        color: okMa.containsMouse ? "#0a0a0f" : "#00FF9C"
                        font.pixelSize: 16
                        font.bold: true
                        font.family: "Cyber Alert"

                        Behavior on color { ColorAnimation { duration: 120 } }
                    }

                    MouseArea {
                        id: okMa
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: {
                            var hex = colorToHex(hsvToColor(pickerHue, pickerSat, pickerVal));
                            if (activeZone === 1) zone1Color = hex;
                            else if (activeZone === 2) zone2Color = hex;
                            else if (activeZone === 3) zone3Color = hex;
                            else if (activeZone === 4) zone4Color = hex;
                            colorPickerPopup.visible = false;
                        }
                    }
                }

                Rectangle {
                    width: 120
                    height: 42
                    radius: 8
                    color: cancelMa.containsMouse ? "#3a1020" : "#12141a"
                    border.color: "#FF3B5C"
                    border.width: 1
                    Behavior on color { ColorAnimation { duration: 120 } }

                    Text {
                        anchors.centerIn: parent
                        text: "CANCEL"
                        color: "#FF3B5C"
                        font.pixelSize: 16
                        font.bold: true
                        font.family: "Cyber Alert"
                    }

                    MouseArea {
                        id: cancelMa
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: {
                            colorPickerPopup.visible = false;
                        }
                    }
                }
            }
        }
    }

    // ---- Helper: update hex field from picker HSV ----
    function updateHexFromPicker() {
        var col = hsvToColor(pickerHue, pickerSat, pickerVal);
        hexInput.text = colorToHex(col);
    }
}