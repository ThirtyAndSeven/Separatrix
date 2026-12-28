import QtQuick
import QtQuick.Shapes
import "../../code/patterns.js" as Patterns

Item {
    id: patternRoot

    // Set by the loader in main.qml
    property var root: null

    // Pattern configuration (bound to root when available)
    property var colors: root ? root.colors() : ["#1d1b4b", "#7a3cff", "#ff3d81", "#ffc53d"]
    property int cellSize: root ? (root.effectiveCellSize || root.cellSize || 60) : 60
    property int lineWidth: root ? (root.lineWidth || 2) : 2
    property int angle: root ? (root.angle || 45) : 45
    property int density: root ? (root.density || 5) : 5
    property int seed: root ? (root.seed || 1) : 1

    // Pool of ShapePaths - one per color (max 4 colors) for fills
    Shape {
        id: shape
        anchors.fill: parent
        asynchronous: true

        ShapePath {
            id: path0
            strokeWidth: 0
            fillColor: patternRoot.colors[0] || "#000000"
            PathSvg { id: svg0; path: "" }
        }
        ShapePath {
            id: path1
            strokeWidth: 0
            fillColor: patternRoot.colors[1] || "#000000"
            PathSvg { id: svg1; path: "" }
        }
        ShapePath {
            id: path2
            strokeWidth: 0
            fillColor: patternRoot.colors[2] || "#000000"
            PathSvg { id: svg2; path: "" }
        }
        ShapePath {
            id: path3
            strokeWidth: 0
            fillColor: patternRoot.colors[3] || "#000000"
            PathSvg { id: svg3; path: "" }
        }
    }

    // Stroke-only paths (for line-based patterns)
    Shape {
        id: strokeShape
        anchors.fill: parent
        asynchronous: true

        ShapePath {
            id: stroke0
            fillColor: "transparent"
            strokeColor: patternRoot.colors[0] || "#ffffff"
            strokeWidth: patternRoot.lineWidth
            capStyle: ShapePath.RoundCap
            joinStyle: ShapePath.RoundJoin
            PathSvg { id: strokeSvg0; path: "" }
        }
        ShapePath {
            id: stroke1
            fillColor: "transparent"
            strokeColor: patternRoot.colors[1] || "#ffffff"
            strokeWidth: patternRoot.lineWidth
            capStyle: ShapePath.RoundCap
            joinStyle: ShapePath.RoundJoin
            PathSvg { id: strokeSvg1; path: "" }
        }
        ShapePath {
            id: stroke2
            fillColor: "transparent"
            strokeColor: patternRoot.colors[2] || "#ffffff"
            strokeWidth: patternRoot.lineWidth
            capStyle: ShapePath.RoundCap
            joinStyle: ShapePath.RoundJoin
            PathSvg { id: strokeSvg2; path: "" }
        }
        ShapePath {
            id: stroke3
            fillColor: "transparent"
            strokeColor: patternRoot.colors[3] || "#ffffff"
            strokeWidth: patternRoot.lineWidth
            capStyle: ShapePath.RoundCap
            joinStyle: ShapePath.RoundJoin
            PathSvg { id: strokeSvg3; path: "" }
        }
    }

    // Accumulators for path data per color
    property var fillPaths: ["", "", "", ""]
    property var strokePaths: ["", "", "", ""]

    function resetPaths() {
        fillPaths = ["", "", "", ""]
        strokePaths = ["", "", "", ""]
    }

    function addFill(colorIndex, pathData) {
        var idx = colorIndex % 4
        fillPaths[idx] += pathData + " "
    }

    function addStroke(colorIndex, pathData) {
        var idx = colorIndex % 4
        strokePaths[idx] += pathData + " "
    }

    function flushPaths() {
        svg0.path = fillPaths[0]
        svg1.path = fillPaths[1]
        svg2.path = fillPaths[2]
        svg3.path = fillPaths[3]
        strokeSvg0.path = strokePaths[0]
        strokeSvg1.path = strokePaths[1]
        strokeSvg2.path = strokePaths[2]
        strokeSvg3.path = strokePaths[3]
    }

    // Override in subclasses
    function rebuild() {}
    function updateFrame(time) {}

    onWidthChanged: rebuild()
    onHeightChanged: rebuild()
    Component.onCompleted: rebuild()
}
