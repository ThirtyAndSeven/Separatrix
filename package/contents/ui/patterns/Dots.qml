import QtQuick
import QtQuick.Shapes
import "../../code/patterns.js" as Patterns

PatternBase {
    id: dots

    function rebuild() {
        drawDots(0)
    }

    function updateFrame(time) {
        drawDots(time)
    }

    function drawDots(time) {
        var w = width
        var h = height
        if (w <= 0 || h <= 0) return

        resetPaths()

        var cs = cellSize
        var grid = Patterns.gridDimensions(w, h, cs)
        var rng = Patterns.seededRandom(seed)
        var colorCount = colors.length
        var dotRadius = cs * 0.3
        var pulseSpeed = 2.0

        for (var row = 0; row < grid.rows; row++) {
            for (var col = 0; col < grid.cols; col++) {
                var cx = col * cs + cs / 2
                var cy = row * cs + cs / 2

                // Animated radius pulsing
                var phase = (col + row) * 0.5
                var pulse = 1.0 + 0.3 * Math.sin(time * pulseSpeed + phase)
                var r = dotRadius * pulse

                // Choose color based on position with some randomness
                var colorIdx = Math.floor(rng() * colorCount)
                if (density > 1) {
                    colorIdx = (col + row) % colorCount
                }

                var pathData = Patterns.circlePath(cx, cy, r)
                addFill(colorIdx, pathData)
            }
        }

        flushPaths()
    }
}
