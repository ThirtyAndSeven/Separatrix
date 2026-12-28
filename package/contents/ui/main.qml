import QtQuick
import QtQuick.Shapes
import org.kde.plasma.core as PlasmaCore
import org.kde.plasma.plasmoid
import "patterns/" as Patterns
import "../code/patterns.js" as PatternUtils

WallpaperItem {
    id: root

    property string patternType: wallpaper.configuration.patternType || "truchet"
    property color color1: wallpaper.configuration.color1 || "#1d1b4b"
    property color color2: wallpaper.configuration.color2 || "#7a3cff"
    property color color3: wallpaper.configuration.color3 || "#ff3d81"
    property color color4: wallpaper.configuration.color4 || "#ffc53d"
    property color backgroundColor: wallpaper.configuration.oledMode ? "#000000" : (wallpaper.configuration.backgroundColor || "#0a0a0f")
    property bool oledMode: wallpaper.configuration.oledMode || false
    property int cellSize: wallpaper.configuration.cellSize || 60
    property int lineWidth: wallpaper.configuration.lineWidth || 2
    property int angle: wallpaper.configuration.angle || 45
    property int density: wallpaper.configuration.density || 5
    property bool animated: wallpaper.configuration.animated !== undefined ? wallpaper.configuration.animated : true
    property double animationSpeed: wallpaper.configuration.animationSpeed || 1.0
    property int fps: wallpaper.configuration.fps || 30
    property int seed: wallpaper.configuration.seed || 1
    property bool pauseOnBattery: wallpaper.configuration.pauseOnBattery !== undefined ? wallpaper.configuration.pauseOnBattery : true
    property bool pauseWhenCovered: wallpaper.configuration.pauseWhenCovered !== undefined ? wallpaper.configuration.pauseWhenCovered : true
    property bool performanceMode: wallpaper.configuration.performanceMode || false
    property int coverageThreshold: wallpaper.configuration.coverageThreshold || 85

    // Effective values (adjusted by performance mode)
    property int effectiveFps: performanceMode ? Math.max(5, Math.floor(fps / 2)) : fps
    property int effectiveCellSize: performanceMode ? Math.ceil(cellSize * 1.5) : cellSize

    // Animation state
    property double animTime: 0.0
    property bool isPaused: false

    // Battery monitoring
    property bool onBattery: false

    // Window coverage monitoring
    property bool coveredByWindows: false

    // Overall pause state
    property bool shouldPause: {
        if (!animated) return true
        if (isPaused) return true
        if (pauseOnBattery && onBattery) return true
        if (pauseWhenCovered && coveredByWindows) return true
        return false
    }

    function colors() {
        return [color1, color2, color3, color4]
    }

    // Window coverage tracker
    WindowTracker {
        id: windowTracker
        enabled: root.pauseWhenCovered
        threshold: root.coverageThreshold
        onCoverageChanged: {
            root.coveredByWindows = covered
        }
    }

    // Animation timer
    Timer {
        id: animTimer
        interval: 1000 / root.effectiveFps
        running: !root.shouldPause
        repeat: true
        onTriggered: {
            root.animTime += (interval / 1000.0) * root.animationSpeed
            if (patternLoader.item) {
                patternLoader.item.updateFrame(root.animTime)
            }
        }
    }

    // Battery status monitoring
    PlasmaCore.DataSource {
        id: batterySource
        engine: "powermanagement"
        connectedSources: ["Battery"]
        onNewData: {
            var data = batterySource.data["Battery"]
            if (data) {
                root.onBattery = data["On Battery"] || false
            }
        }
        Component.onCompleted: connectedSources = ["Battery"]
    }

    // Background
    Rectangle {
        anchors.fill: parent
        color: root.backgroundColor
    }

    // Pattern renderer
    Loader {
        id: patternLoader
        anchors.fill: parent
        sourceComponent: {
            switch (root.patternType) {
                case "stripes": return stripesComponent
                case "dots": return dotsComponent
                case "rings": return ringsComponent
                case "triangles": return trianglesComponent
                case "waves": return wavesComponent
                case "truchet": return truchetComponent
                default: return truchetComponent
            }
        }
        onLoaded: {
            item.root = root
            item.updateFrame(root.animTime)
        }
    }

    Component {
        id: stripesComponent
        Patterns.Stripes {}
    }
    Component {
        id: dotsComponent
        Patterns.Dots {}
    }
    Component {
        id: ringsComponent
        Patterns.Rings {}
    }
    Component {
        id: trianglesComponent
        Patterns.Triangles {}
    }
    Component {
        id: wavesComponent
        Patterns.Waves {}
    }
    Component {
        id: truchetComponent
        Patterns.Truchet {}
    }

    onWidthChanged: if (patternLoader.item) patternLoader.item.updateFrame(root.animTime)
    onHeightChanged: if (patternLoader.item) patternLoader.item.updateFrame(root.animTime)
}
