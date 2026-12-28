import QtQuick
import QtQuick.Shapes
import "../../code/patterns.js" as Patterns

PatternBase {
    id: rings

    function rebuild() {
        drawRings(0)
    }

    function updateFrame(time) {
        drawRings(time)
    }

    function drawRings(time) {
        var w = width
        var h = height
        if (w <= 0 || h <= 0) return

        resetPaths()

        var cx = w / 2
        var cy = h / 2
        var maxRadius = Math.sqrt(w * w + h * h) / 2
        var ringSpacing = cellSize
        var numRings = Math.ceil(maxRadius / ringSpacing) + 1
        var colorCount = colors.length
        var expandSpeed = 20.0

        for (var i = 0; i < numRings; i++) {
            var baseRadius = i * ringSpacing
            var animatedRadius = (baseRadius + time * expandSpeed) % maxRadius
            var r = animatedRadius

            if (r <= 0) continue

            var colorIdx = i % colorCount
            var strokeW = lineWidth + Math.sin(time * 2 + i * 0.5) * lineWidth * 0.5

            var pathData = Patterns.circlePath(cx, cy, r)
            addStroke(colorIdx, pathData)
        }

        flushPaths()
    }
}
