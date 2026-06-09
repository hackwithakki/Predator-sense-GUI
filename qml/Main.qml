import QtQuick
import QtQuick.Controls
import QtQuick3D.Particles3D 6.2
import org.bluebottle.SysfsWriter
import QtQuick.Layouts

Window {
    visible: true

    property bool initializeCpu: false;
    property bool initializeGpu: false;
    property bool backlightActive: false
    property bool lcdoverrideActive: false
    property bool bootsoundActive: false
    property bool usbchargingActive: false
    property bool batterylimiterActive: false
    property bool batterycalibrationActive: false
    property bool hyperthreadingActive: false
    property bool turboboostActive: false

    property int currentTab: 0


    Component.onCompleted: {
        console.log(writer.getCpuFanSpeed());
        console.log(writer.getGpuFanSpeed());
        console.log(writer.getBacklightTimeout());
        cpuSlider.valueWrapper = Math.round(writer.getCpuFanSpeed());
        gpuSlider.valueWrapper = Math.round(writer.getGpuFanSpeed());

        initializeCpu = true;
        initializeGpu = true;

        lcdoverrideActive = writer.getLCDOverdrive();
        bootsoundActive = writer.getBootAnimationSound();
        backlightActive = writer.getBacklightTimeout();
        usbchargingActive = writer.getUSBCharging();
        batterylimiterActive = writer.getBatteryLimiter();
        batterycalibrationActive = writer.getBatteryCalibration();
        hyperthreadingActive = writer.getHyperthreading();
        turboboostActive = writer.getTurboboost();
    }

    function deactivateAll() {
        thermalButton.active = false;
        profileButton.active = false;
        keyboardButton.active = false;
        batteryButton.active = false;
        advancedButton.active = false;
        miscButton.active = false;
    }

    // Root background
    Rectangle {
        width: parent.width
        height: parent.height
        color: "#0a0a0f"

        SysfsWriter {
            id: writer
        }

        FontLoader {
            id: cyberalert
            source: "qrc:/fonts/CyberAlert-xRv8j.otf"
        }

        FontLoader{
            id: vipnagorgialla
            source: "qrc:/fonts/Vipnagorgialla Rg.otf"
        }

        // =============================================
        // TOP TITLE BAR
        // =============================================
        Rectangle {
            id: titleBar
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            height: 60
            color: "transparent"
            z: 10

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 30
                anchors.rightMargin: 30
                spacing: 12

                // Predator branding (left)
                Row {
                    spacing: 8
                    Layout.alignment: Qt.AlignVCenter

                    Text {
                        text: "PREDATORSENSE"
                        color: "#00FF9C"
                        font.pixelSize: 20
                        font.family: "Cyber Alert"
                        font.letterSpacing: 4
                        anchors.verticalCenter: parent.verticalCenter
                    }

                    Text {
                        text: "///"
                        color: "#2a3040"
                        font.pixelSize: 20
                        font.family: "Cyber Alert"
                        anchors.verticalCenter: parent.verticalCenter
                    }

                    Text {
                        text: ["THERMAL", "PROFILES", "KEYBOARD", "BATTERY", "ADVANCED", "MISC"][currentTab]
                        color: "#6b7a8d"
                        font.pixelSize: 16
                        font.family: "Cyber Alert"
                        font.letterSpacing: 2
                        anchors.verticalCenter: parent.verticalCenter

                        Behavior on text {
                            // no animation on text itself, but we add a fade
                        }
                    }
                }

                Item { Layout.fillWidth: true }

                // System status indicators (right)
                Row {
                    spacing: 16
                    Layout.alignment: Qt.AlignVCenter

                    // CPU temp mini indicator
                    Row {
                        spacing: 4
                        Text {
                            text: "CPU"
                            color: "#6b7a8d"
                            font.pixelSize: 11
                            font.family: "Cyber Alert"
                            anchors.verticalCenter: parent.verticalCenter
                        }
                        Text {
                            text: dataModel.cpuTemp + "°C"
                            color: dataModel.cpuTemp > 80 ? "#FF3B5C" : "#00FF9C"
                            font.pixelSize: 14
                            font.family: "Cyber Alert"
                            anchors.verticalCenter: parent.verticalCenter

                            Behavior on color {
                                ColorAnimation { duration: 500 }
                            }
                        }
                    }

                    // Divider
                    Rectangle {
                        width: 1
                        height: 20
                        color: "#1e2330"
                        anchors.verticalCenter: parent.verticalCenter
                    }

                    // GPU temp mini indicator
                    Row {
                        spacing: 4
                        Text {
                            text: "GPU"
                            color: "#6b7a8d"
                            font.pixelSize: 11
                            font.family: "Cyber Alert"
                            anchors.verticalCenter: parent.verticalCenter
                        }
                        Text {
                            text: dataModel.gpuTemp + "°C"
                            color: dataModel.gpuTemp > 80 ? "#FF3B5C" : "#00FF9C"
                            font.pixelSize: 14
                            font.family: "Cyber Alert"
                            anchors.verticalCenter: parent.verticalCenter

                            Behavior on color {
                                ColorAnimation { duration: 500 }
                            }
                        }
                    }
                }
            }

            // Bottom border line
            Rectangle {
                anchors.bottom: parent.bottom
                anchors.left: parent.left
                anchors.right: parent.right
                height: 1
                color: "#1e2330"
            }
        }

        // =============================================
        // MAIN LAYOUT: SIDEBAR + CONTENT
        // =============================================
        RowLayout {
            spacing: 0
            anchors.fill: parent
            anchors.topMargin: titleBar.height

            // --- SIDEBAR ---
            CyberNavbar {
                width: 280
                Layout.fillHeight: true
                Layout.minimumWidth: 50
                Layout.preferredWidth: 280
                Layout.maximumWidth: 280

                ColumnLayout {
                    id: navbarColumn
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.leftMargin: 4
                    anchors.rightMargin: 4
                    anchors.top: parent.top
                    anchors.topMargin: 90
                    spacing: 4
                    clip: false

                    CyberSelectButton {
                        id: thermalButton
                        Layout.fillWidth: true
                        displayText: "THERMAL"
                        active: true

                        onCliced: {
                            deactivateAll()
                            active = true
                            currentTab = 0
                        }
                    }

                    CyberSelectButton {
                        id: profileButton
                        Layout.fillWidth: true
                        displayText: "PROFILES"

                        onCliced: {
                            deactivateAll()
                            active = true
                            currentTab = 1
                        }
                    }

                    CyberSelectButton {
                        id: keyboardButton
                        Layout.fillWidth: true
                        displayText: "KEYBOARD"

                        onCliced: {
                            deactivateAll()
                            active = true
                            currentTab = 2
                        }
                    }

                    CyberSelectButton {
                        id: batteryButton
                        Layout.fillWidth: true
                        displayText: "BATTERY"

                        onCliced: {
                            deactivateAll()
                            active = true
                            currentTab = 3
                        }
                    }

                    CyberSelectButton {
                        id: advancedButton
                        Layout.fillWidth: true
                        displayText: "ADVANCED"

                        onCliced: {
                            deactivateAll()
                            active = true
                            currentTab = 4
                        }
                    }

                    CyberSelectButton {
                        id: miscButton
                        Layout.fillWidth: true
                        displayText: "MISC"

                        onCliced: {
                            deactivateAll()
                            active = true
                            currentTab = 5
                        }
                    }
                }
            }

            // Sidebar border
            Rectangle {
                Layout.fillHeight: true
                Layout.preferredWidth: 1
                color: "#1e2330"
            }

            // --- CONTENT AREA ---
            Item {
                Layout.fillWidth: true
                Layout.fillHeight: true

                // Content pages with crossfade
                StackLayout {
                    id: tabsStack
                    anchors.fill: parent
                    anchors.margins: 20
                    currentIndex: currentTab

                    // =============================================
                    // TAB 0: THERMAL
                    // =============================================
                    RowLayout {
                        anchors.fill: parent
                        spacing: 30

                        ColumnLayout {
                            id: column1
                            Layout.fillWidth: true
                            Layout.minimumWidth: 50
                            Layout.preferredWidth: 600
                            Layout.maximumWidth: 600
                            Layout.fillHeight: true

                            spacing: 0
                            clip: false

                            // CPU Header
                            Text {
                                text: "CPU FAN"
                                color: "#6b7a8d"
                                font.pixelSize: 16
                                font.family: "Cyber Alert"
                                font.letterSpacing: 3
                                Layout.alignment: Qt.AlignHCenter
                                Layout.topMargin: 10
                            }

                            CyberLabel {
                                id: cpuLabel
                                Layout.fillWidth: true
                                Layout.topMargin: 10
                                Layout.minimumHeight: 50
                                Layout.preferredHeight: 120
                                Layout.maximumHeight: 120
                                temperature: dataModel.cpuTemp

                                height: 100
                                anchors.horizontalCenter: parent.horizontalCenter
                            }

                            SpeedoMeter {
                                id: cpuMeter
                                Layout.topMargin: 20
                                Layout.minimumHeight: 50
                                Layout.preferredHeight: 350
                                Layout.maximumHeight: 350
                                width: 350
                                height: 350
                                level: dataModel.cpuFanRPM

                                anchors.horizontalCenter: parent.horizontalCenter
                            }

                            CyberSlider {
                                id: cpuSlider
                                width: parent.width
                                Layout.fillWidth: true
                                Layout.topMargin: 30
                                height: 50
                                stepsize: 1
                                valueWrapper: 0

                                to: 100
                                from: 0
                                anchors.horizontalCenter: parent.horizontalCenter

                                Timer {
                                    id: sliderTimer
                                    interval: 500
                                    onTriggered: {
                                        if (initializeCpu)
                                        {
                                            writer.setFanSpeed(cpuSlider.valueWrapper, gpuSlider.valueWrapper)
                                        }
                                    }
                                }

                                onValueChangedWrapper: {
                                    if (initializeCpu)
                                    {
                                        sliderTimer.restart()
                                    }
                                }
                            }
                        }

                        // Vertical divider
                        Rectangle {
                            Layout.fillHeight: true
                            Layout.preferredWidth: 1
                            Layout.topMargin: 40
                            Layout.bottomMargin: 40
                            color: "#1e2330"
                        }

                        ColumnLayout {
                            id: column2
                            Layout.fillWidth: true
                            Layout.minimumWidth: 50
                            Layout.preferredWidth: 600
                            Layout.maximumWidth: 600

                            spacing: 0
                            clip: false

                            // GPU Header
                            Text {
                                text: "GPU FAN"
                                color: "#6b7a8d"
                                font.pixelSize: 16
                                font.family: "Cyber Alert"
                                font.letterSpacing: 3
                                Layout.alignment: Qt.AlignHCenter
                                Layout.topMargin: 10
                            }

                            CyberLabel {
                                id: gpuLabel
                                Layout.fillWidth: true
                                Layout.topMargin: 10
                                Layout.minimumHeight: 50
                                Layout.preferredHeight: 120
                                Layout.maximumHeight: 120
                                temperature: dataModel.gpuTemp

                                height: 120
                                anchors.horizontalCenter: parent.horizontalCenter

                                Timer {
                                    interval: 5000
                                    running: true
                                    repeat: true
                                    onTriggered: {
                                    }
                                }
                            }

                            SpeedoMeter {
                                id: gpuMeter
                                Layout.topMargin: 20
                                Layout.minimumHeight: 50
                                Layout.preferredHeight: 350
                                Layout.maximumHeight: 350
                                width: 350
                                height: 350
                                level: dataModel.gpuFanRPM

                                anchors.horizontalCenter: parent.horizontalCenter
                            }

                            CyberSlider {
                                id: gpuSlider
                                width: parent.width
                                Layout.fillWidth: true
                                Layout.topMargin: 30
                                height: 50
                                stepsize: 1
                                valueWrapper: 0

                                to: 100
                                from: 0
                                anchors.horizontalCenter: parent.horizontalCenter

                                Timer {
                                    id: sliderTimer1
                                    interval: 500
                                    onTriggered: {
                                        if (initializeGpu)
                                        {
                                            writer.setFanSpeed(cpuSlider.valueWrapper, gpuSlider.valueWrapper)
                                        }
                                    }
                                }

                                onValueChangedWrapper:
                                {
                                    if (initializeGpu)
                                    {
                                        sliderTimer1.restart()
                                    }
                                }
                            }
                        }
                    }

                    // =============================================
                    // TAB 1: PROFILES
                    // =============================================
                    RowLayout {
                        spacing: 20
                        anchors.fill: parent
                        anchors.topMargin: 120
                        anchors.rightMargin: 0

                        CyberModeButton {
                            width: (parent.width - 20 * 3) / 4;
                            mode: "QUIET"
                            description: "Perfect for classrooms"
                            source: "qrc:/images/cyber_mode_quiet.png"

                            onClickedWrapper:
                            {
                                writer.setPlatformProfile("quiet");
                            }
                        }

                        CyberModeButton {
                            width: (parent.width - 20 * 3) / 4;
                            mode: "BALANCED"
                            description: "Daily use"
                            source: "qrc:/images/cyber_mode_balanced.png"

                            onClickedWrapper:
                            {
                                writer.setPlatformProfile("balanced");
                            }
                        }

                        CyberModeButton {
                            width: (parent.width - 20 * 3) / 4;
                            mode: "HEAVY"
                            description: "For heavy workflows"
                            source: "qrc:/images/cyber_mode_heavy.png"

                            onClickedWrapper:
                            {
                                writer.setPlatformProfile("balanced-performance");
                            }
                        }

                        CyberModeButton {
                            width: (parent.width - 20 * 3) / 4;
                            mode: "TURBO"
                            description: "CPU and GPU Overclocked"
                            source: "qrc:/images/cyber_mode_turbo.png"

                            onClickedWrapper:
                            {
                                writer.setPlatformProfile("performance");
                            }
                        }
                    }

                    // =============================================
                    // TAB 2: KEYBOARD
                    // =============================================
                    KeyboardPage {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                    }

                    // =============================================
                    // TAB 3: BATTERY
                    // =============================================
                    ColumnLayout {
                        id: batterySection
                        anchors.fill: parent
                        spacing: 30
                        anchors.topMargin: 120
                        anchors.rightMargin: 20

                        // Section header
                        Text {
                            text: "BATTERY MANAGEMENT"
                            color: "#6b7a8d"
                            font.pixelSize: 16
                            font.family: "Cyber Alert"
                            font.letterSpacing: 3
                            Layout.alignment: Qt.AlignLeft
                            Layout.leftMargin: 10
                        }

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 30

                            CyberMiscItem {
                                id: batterylimiterItem
                                Layout.fillWidth: true
                                height: 379
                                active: batterylimiterActive

                                onStateChangedWrapper: {
                                    console.log("hello");
                                    writer.setBatteryLimiter(batterylimiterItem.active);
                                }

                                heading: "BATTERY LIMITER"
                                description: "Limits battery charging to 80%, preserving battery health for laptops primarily used while plugged into AC power"
                            }

                            CyberMiscItem {
                                id: batterycalibrationItem
                                Layout.fillWidth: true
                                height: 379
                                active: batterycalibrationActive

                                onStateChangedWrapper: {
                                    writer.setBatteryCalibration(batterycalibrationItem.active);
                                }

                                heading: "BATTERY CALIBRATION"
                                description: "This function calibrates your battery to provide a more accurate percentage reading. It involves charging the battery to 100%, draining it to 0%, and recharging it back to 100%. Do not unplug the laptop from AC power during calibration."
                            }
                        }

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 30

                            CyberMiscItem {
                                id: usbchargingItem
                                Layout.fillWidth: true
                                height: 379
                                width: batterycalibrationItem.width
                                active: usbchargingActive

                                onStateChangedWrapper: {
                                    writer.setUSBCharging(batterycalibrationItem.active);
                                }

                                heading: "USB CHARGING"
                                description: "Allows the USB charging port to provide power even when the laptop is off"
                            }
                        }
                    }

                    // =============================================
                    // TAB 4: ADVANCED
                    // =============================================
                    ColumnLayout {
                        id: advancedSection
                        anchors.fill: parent
                        spacing: 30
                        anchors.topMargin: 120
                        anchors.rightMargin: 20

                        // Section header
                        Text {
                            text: "ADVANCED SETTINGS"
                            color: "#6b7a8d"
                            font.pixelSize: 16
                            font.family: "Cyber Alert"
                            font.letterSpacing: 3
                            Layout.alignment: Qt.AlignLeft
                            Layout.leftMargin: 10
                        }

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 30

                            CyberMiscItem {
                                id: hyperthreadingItem
                                Layout.fillWidth: true
                                height: 379
                                active: hyperthreadingActive

                                onStateChangedWrapper: {
                                    console.log("hello");
                                    writer.setHyperthreading(hyperthreadingItem.active);
                                }

                                heading: "HYPERTHREADING"
                                description: "Hyperthreading allows a CPU core to run two tasks at once for faster performance"
                            }

                            CyberMiscItem {
                                id: turboboostItem
                                Layout.fillWidth: true
                                height: 379
                                active: turboboostActive

                                onStateChangedWrapper: {
                                    writer.setTurboboost(turboboostItem.active);
                                }

                                heading: "TURBO BOOST"
                                description: "Turbo Boost dynamically increases your CPU speed when needed for better performance"
                            }
                        }
                    }

                    // =============================================
                    // TAB 5: MISC
                    // =============================================
                    ColumnLayout {
                        id: miscSection
                        anchors.fill: parent
                        spacing: 30
                        anchors.topMargin: 120
                        anchors.rightMargin: 20

                        // Section header
                        Text {
                            text: "MISCELLANEOUS"
                            color: "#6b7a8d"
                            font.pixelSize: 16
                            font.family: "Cyber Alert"
                            font.letterSpacing: 3
                            Layout.alignment: Qt.AlignLeft
                            Layout.leftMargin: 10
                        }

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 30

                            CyberMiscItem {
                                id: lcdItem
                                Layout.fillWidth: true
                                height: 379
                                active: lcdoverrideActive

                                onStateChangedWrapper: {
                                    console.log("hello");
                                    writer.setLCDOverdrive(lcdItem.active);
                                }

                                heading: "LCD OVERDRIVE"
                                description: "Reduces LCD latency and minimizes ghosting"
                            }

                            CyberMiscItem {
                                id: bootItem
                                Layout.fillWidth: true
                                height: 379
                                active: bootsoundActive

                                onStateChangedWrapper: {
                                    writer.setBootAnimationSound(bootItem.active);
                                }

                                heading: "BOOT ANIMATION SOUND"
                                description: "Enables or disables custom boot animation and sound"
                            }
                        }

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 30

                            CyberMiscItem {
                                id: backlightItem
                                width: bootItem.width
                                height: 379
                                active: backlightActive

                                onStateChangedWrapper: {
                                    writer.setBacklightTimeout(backlightItem.active);
                                }

                                heading: "BACKLIGHT TIMEOUT"
                                description: "This feature turns off the keyboard RGB after 30 seconds of idle mode"
                            }
                        }
                    }
                }

                // Ambient animated particles/glow line at the bottom
                Rectangle {
                    anchors.bottom: parent.bottom
                    anchors.left: parent.left
                    anchors.right: parent.right
                    height: 2
                    z: 5

                    gradient: Gradient {
                        orientation: Gradient.Horizontal
                        GradientStop { position: 0.0; color: "transparent" }
                        GradientStop { position: 0.2; color: "#00FF9C" }
                        GradientStop { position: 0.5; color: "#00E5A0" }
                        GradientStop { position: 0.8; color: "#00FF9C" }
                        GradientStop { position: 1.0; color: "transparent" }
                    }

                    opacity: 0.3

                    SequentialAnimation on opacity {
                        loops: Animation.Infinite
                        NumberAnimation { from: 0.2; to: 0.5; duration: 3000; easing.type: Easing.InOutSine }
                        NumberAnimation { from: 0.5; to: 0.2; duration: 3000; easing.type: Easing.InOutSine }
                    }
                }
            }
        }
    }
}
