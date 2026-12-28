import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Dialogs
import org.kde.kirigami as Kirigami

ColumnLayout {
    id: root
    spacing: Kirigami.Units.largeSpacing

    property string cfg_patternType: wallpaper.configuration.patternType
    property string cfg_color1: wallpaper.configuration.color1
    property string cfg_color2: wallpaper.configuration.color2
    property string cfg_color3: wallpaper.configuration.color3
    property string cfg_color4: wallpaper.configuration.color4
    property string cfg_backgroundColor: wallpaper.configuration.backgroundColor
    property bool cfg_oledMode: wallpaper.configuration.oledMode
    property int cfg_cellSize: wallpaper.configuration.cellSize
    property int cfg_lineWidth: wallpaper.configuration.lineWidth
    property int cfg_angle: wallpaper.configuration.angle
    property int cfg_density: wallpaper.configuration.density
    property bool cfg_animated: wallpaper.configuration.animated
    property double cfg_animationSpeed: wallpaper.configuration.animationSpeed
    property int cfg_fps: wallpaper.configuration.fps
    property int cfg_seed: wallpaper.configuration.seed
    property bool cfg_pauseOnBattery: wallpaper.configuration.pauseOnBattery
    property bool cfg_pauseWhenCovered: wallpaper.configuration.pauseWhenCovered
    property bool cfg_performanceMode: wallpaper.configuration.performanceMode
    property int cfg_coverageThreshold: wallpaper.configuration.coverageThreshold

    signal configurationChanged

    function saveConfig() {
        wallpaper.configuration.patternType = patternCombo.currentValue
        wallpaper.configuration.color1 = color1Field.color.toString()
        wallpaper.configuration.color2 = color2Field.color.toString()
        wallpaper.configuration.color3 = color3Field.color.toString()
        wallpaper.configuration.color4 = color4Field.color.toString()
        wallpaper.configuration.backgroundColor = bgColorField.color.toString()
        wallpaper.configuration.oledMode = oledCheck.checked
        wallpaper.configuration.cellSize = cellSizeSlider.value
        wallpaper.configuration.lineWidth = lineWidthSlider.value
        wallpaper.configuration.angle = angleSlider.value
        wallpaper.configuration.density = densitySlider.value
        wallpaper.configuration.animated = animatedCheck.checked
        wallpaper.configuration.animationSpeed = speedSlider.value
        wallpaper.configuration.fps = fpsSlider.value
        wallpaper.configuration.seed = seedField.value
        wallpaper.configuration.pauseOnBattery = pauseBatteryCheck.checked
        wallpaper.configuration.pauseWhenCovered = pauseCoveredCheck.checked
        wallpaper.configuration.performanceMode = performanceModeCheck.checked
        wallpaper.configuration.coverageThreshold = coverageSlider.value
        wallpaper.configurationChanged()
    }

    Kirigami.FormLayout {
        Layout.fillWidth: true

        ComboBox {
            id: patternCombo
            Kirigami.FormData.label: "Pattern"
            model: [
                { text: "Truchet Tiles", value: "truchet" },
                { text: "Stripes", value: "stripes" },
                { text: "Dots", value: "dots" },
                { text: "Rings", value: "rings" },
                { text: "Triangles", value: "triangles" },
                { text: "Waves", value: "waves" }
            ]
            textRole: "text"
            valueRole: "value"
            Component.onCompleted: {
                for (var i = 0; i < model.length; i++) {
                    if (model[i].value === cfg_patternType) {
                        currentIndex = i
                        break
                    }
                }
            }
            onActivated: saveConfig()
        }

        Item { Kirigami.FormData.isSection: true }

        Label {
            Kirigami.FormData.isSection: true
            text: "Colors"
        }

        RowLayout {
            Kirigami.FormData.label: "Palette"
            spacing: Kirigami.Units.smallSpacing

            Rectangle {
                id: color1Field
                width: 40; height: 40
                radius: 4
                color: cfg_color1
                border.color: Kirigami.Theme.textColor
                border.width: 1
                MouseArea {
                    anchors.fill: parent
                    onClicked: colorDialog1.open()
                }
            }
            Rectangle {
                id: color2Field
                width: 40; height: 40
                radius: 4
                color: cfg_color2
                border.color: Kirigami.Theme.textColor
                border.width: 1
                MouseArea {
                    anchors.fill: parent
                    onClicked: colorDialog2.open()
                }
            }
            Rectangle {
                id: color3Field
                width: 40; height: 40
                radius: 4
                color: cfg_color3
                border.color: Kirigami.Theme.textColor
                border.width: 1
                MouseArea {
                    anchors.fill: parent
                    onClicked: colorDialog3.open()
                }
            }
            Rectangle {
                id: color4Field
                width: 40; height: 40
                radius: 4
                color: cfg_color4
                border.color: Kirigami.Theme.textColor
                border.width: 1
                MouseArea {
                    anchors.fill: parent
                    onClicked: colorDialog4.open()
                }
            }
        }

        RowLayout {
            Kirigami.FormData.label: "Background"
            spacing: Kirigami.Units.smallSpacing

            Rectangle {
                id: bgColorField
                width: 40; height: 40
                radius: 4
                color: cfg_oledMode ? "#000000" : cfg_backgroundColor
                border.color: Kirigami.Theme.textColor
                border.width: 1
                enabled: !oledCheck.checked
                opacity: enabled ? 1.0 : 0.5
                MouseArea {
                    anchors.fill: parent
                    enabled: !oledCheck.checked
                    onClicked: bgColorDialog.open()
                }
            }

            CheckBox {
                id: oledCheck
                text: "OLED mode (true black)"
                checked: cfg_oledMode
                onToggled: saveConfig()
            }
        }

        Item { Kirigami.FormData.isSection: true }

        Label {
            Kirigami.FormData.isSection: true
            text: "Pattern Settings"
        }

        RowLayout {
            Kirigami.FormData.label: "Cell size"
            Layout.fillWidth: true
            Slider {
                id: cellSizeSlider
                Layout.fillWidth: true
                from: 10; to: 200; stepSize: 5
                value: cfg_cellSize
                onMoved: saveConfig()
            }
            Label { text: cellSizeSlider.value + " px"; Layout.minimumWidth: 50 }
        }

        RowLayout {
            Kirigami.FormData.label: "Line width"
            Layout.fillWidth: true
            Slider {
                id: lineWidthSlider
                Layout.fillWidth: true
                from: 1; to: 20; stepSize: 1
                value: cfg_lineWidth
                onMoved: saveConfig()
            }
            Label { text: lineWidthSlider.value + " px"; Layout.minimumWidth: 50 }
        }

        RowLayout {
            Kirigami.FormData.label: "Angle"
            Layout.fillWidth: true
            Slider {
                id: angleSlider
                Layout.fillWidth: true
                from: 0; to: 360; stepSize: 15
                value: cfg_angle
                onMoved: saveConfig()
            }
            Label { text: angleSlider.value + "°"; Layout.minimumWidth: 50 }
        }

        RowLayout {
            Kirigami.FormData.label: "Density"
            Layout.fillWidth: true
            Slider {
                id: densitySlider
                Layout.fillWidth: true
                from: 1; to: 20; stepSize: 1
                value: cfg_density
                onMoved: saveConfig()
            }
            Label { text: densitySlider.value; Layout.minimumWidth: 50 }
        }

        RowLayout {
            Kirigami.FormData.label: "Seed"
            SpinBox {
                id: seedField
                from: 0; to: 999999
                value: cfg_seed
                onValueModified: saveConfig()
            }
            Button {
                text: "Randomize"
                icon.name: "dice"
                onClicked: {
                    seedField.value = Math.floor(Math.random() * 999999)
                    saveConfig()
                }
            }
        }

        Item { Kirigami.FormData.isSection: true }

        Label {
            Kirigami.FormData.isSection: true
            text: "Animation"
        }

        CheckBox {
            id: animatedCheck
            Kirigami.FormData.label: "Enabled"
            text: "Animate pattern"
            checked: cfg_animated
            onToggled: saveConfig()
        }

        RowLayout {
            Kirigami.FormData.label: "Speed"
            Layout.fillWidth: true
            enabled: animatedCheck.checked
            Slider {
                id: speedSlider
                Layout.fillWidth: true
                from: 0.1; to: 5.0; stepSize: 0.1
                value: cfg_animationSpeed
                onMoved: saveConfig()
            }
            Label { text: speedSlider.value.toFixed(1) + "x"; Layout.minimumWidth: 50 }
        }

        RowLayout {
            Kirigami.FormData.label: "FPS"
            Layout.fillWidth: true
            enabled: animatedCheck.checked
            Slider {
                id: fpsSlider
                Layout.fillWidth: true
                from: 5; to: 60; stepSize: 5
                value: cfg_fps
                onMoved: saveConfig()
            }
            Label { text: fpsSlider.value; Layout.minimumWidth: 50 }
        }

        CheckBox {
            id: pauseBatteryCheck
            Kirigami.FormData.label: "Battery"
            text: "Pause animation on battery power"
            checked: cfg_pauseOnBattery
            onToggled: saveConfig()
        }

        Item { Kirigami.FormData.isSection: true }

        Label {
            Kirigami.FormData.isSection: true
            text: "Performance"
        }

        CheckBox {
            id: performanceModeCheck
            Kirigami.FormData.label: "Performance mode"
            text: "Reduce FPS and increase cell size for lower CPU usage"
            checked: cfg_performanceMode
            onToggled: saveConfig()
        }

        CheckBox {
            id: pauseCoveredCheck
            Kirigami.FormData.label: "Window coverage"
            text: "Pause animation when covered by windows"
            checked: cfg_pauseWhenCovered
            onToggled: saveConfig()
        }

        RowLayout {
            Kirigami.FormData.label: "Coverage threshold"
            Layout.fillWidth: true
            enabled: pauseCoveredCheck.checked
            Slider {
                id: coverageSlider
                Layout.fillWidth: true
                from: 0; to: 100; stepSize: 5
                value: cfg_coverageThreshold
                onMoved: saveConfig()
            }
            Label { text: coverageSlider.value + "%"; Layout.minimumWidth: 50 }
        }
    }

    // Color picker dialogs
    ColorDialog {
        id: colorDialog1
        title: "Primary Color"
        selectedColor: cfg_color1
        onAccepted: { color1Field.color = selectedColor; saveConfig() }
    }
    ColorDialog {
        id: colorDialog2
        title: "Secondary Color"
        selectedColor: cfg_color2
        onAccepted: { color2Field.color = selectedColor; saveConfig() }
    }
    ColorDialog {
        id: colorDialog3
        title: "Tertiary Color"
        selectedColor: cfg_color3
        onAccepted: { color3Field.color = selectedColor; saveConfig() }
    }
    ColorDialog {
        id: colorDialog4
        title: "Quaternary Color"
        selectedColor: cfg_color4
        onAccepted: { color4Field.color = selectedColor; saveConfig() }
    }
    ColorDialog {
        id: bgColorDialog
        title: "Background Color"
        selectedColor: cfg_backgroundColor
        onAccepted: { bgColorField.color = selectedColor; saveConfig() }
    }
}
