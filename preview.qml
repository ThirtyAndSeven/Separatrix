import QtQuick
import QtQuick.Window
import "package/contents/ui/patterns/" as Patterns

Window {
    id: previewWindow
    width: 1280
    height: 720
    visible: true
    title: "Separatrix Preview"
    color: "#0a0a0f"

    property string currentPattern: "truchet"
    property double animTime: 0.0
    property var patternColors: ["#1d1b4b", "#7a3cff", "#ff3d81", "#ffc53d"]
    property int patternCellSize: 60
    property int patternLineWidth: 2
    property int patternAngle: 45
    property int patternDensity: 5
    property int patternSeed: 1

    // Mock root object that patterns expect
    QtObject {
        id: mockRoot
        property int cellSize: previewWindow.patternCellSize
        property int lineWidth: previewWindow.patternLineWidth
        property int angle: previewWindow.patternAngle
        property int density: previewWindow.patternDensity
        property int seed: previewWindow.patternSeed
        function colors() { return previewWindow.patternColors }
    }

    Timer {
        interval: 33 // ~30 FPS
        running: true
        repeat: true
        onTriggered: {
            previewWindow.animTime += 0.033
            if (patternLoader.item) {
                patternLoader.item.updateFrame(previewWindow.animTime)
            }
        }
    }

    Loader {
        id: patternLoader
        anchors.fill: parent
        sourceComponent: {
            switch (previewWindow.currentPattern) {
                case "stripes": return stripesComp
                case "dots": return dotsComp
                case "rings": return ringsComp
                case "triangles": return trianglesComp
                case "waves": return wavesComp
                case "truchet": return truchetComp
                default: return truchetComp
            }
        }
        onLoaded: {
            item.root = mockRoot
            item.updateFrame(previewWindow.animTime)
        }
    }

    Component { id: stripesComp; Patterns.Stripes {} }
    Component { id: dotsComp; Patterns.Dots {} }
    Component { id: ringsComp; Patterns.Rings {} }
    Component { id: trianglesComp; Patterns.Triangles {} }
    Component { id: wavesComp; Patterns.Waves {} }
    Component { id: truchetComp; Patterns.Truchet {} }

    // Simple keyboard controls for testing
    focus: true
    Keys.onPressed: (event) => {
        switch (event.key) {
            case Qt.Key_1: currentPattern = "truchet"; break
            case Qt.Key_2: currentPattern = "stripes"; break
            case Qt.Key_3: currentPattern = "dots"; break
            case Qt.Key_4: currentPattern = "rings"; break
            case Qt.Key_5: currentPattern = "triangles"; break
            case Qt.Key_6: currentPattern = "waves"; break
            case Qt.Key_B: color = color === "#000000" ? "#0a0a0f" : "#000000"; break
            case Qt.Key_Q: Qt.quit(); break
        }
    }

    Text {
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 20
        color: "white"
        font.pixelSize: 14
        text: "Pattern: " + currentPattern + " | Keys 1-6: switch | B: toggle black | Q: quit"
    }
}
