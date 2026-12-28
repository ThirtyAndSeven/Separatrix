import QtQuick
import QtQuick.Shapes
import "../../code/patterns.js" as Patterns

PatternBase {
    id: triangles

    function rebuild() {
        drawTriangles(0)
    }

    function updateFrame(time) {
        drawTriangles(time)
    }

    function drawTriangles(time) {
        var w = width
        var h = height
        if (w <= 0 || h <= 0) return

        resetPaths()

        var cs = cellSize
        var triHeight = cs * Math.sqrt(3) / 2
        var cols = Math.ceil(w / cs) + 2
        var rows = Math.ceil(h / triHeight) + 2
        var colorCount = colors.length
        var rng = Patterns.seededRandom(seed)

        for (var row = 0; row < rows; row++) {
            for (var col = 0; col < cols; col++) {
                var offsetX = (row % 2) * cs / 2
                var x = col * cs + offsetX - cs
                var y = row * triHeight - triHeight

                // Alternate triangle orientation
                var isUp = (col + row) % 2 === 0

                var p1x, p1y, p2x, p2y, p3x, p3y
                if (isUp) {
                    p1x = x;       p1y = y + triHeight
                    p2x = x + cs;  p2y = y + triHeight
                    p3x = x + cs/2; p3y = y
                } else {
                    p1x = x;       p1y = y
                    p2x = x + cs;  p2y = y
                    p3x = x + cs/2; p3y = y + triHeight
                }

                // Slight animation: shift color phase over time
                var colorPhase = Math.floor(time * 0.5) % colorCount
                var colorIdx = (col + row + colorPhase) % colorCount

                // Add some randomness
                if (density > 5) {
                    colorIdx = Math.floor(rng() * colorCount)
                }

                var pathData = "M " + p1x + " " + p1y +
                              " L " + p2x + " " + p2y +
                              " L " + p3x + " " + p3y + " Z"

                addFill(colorIdx, pathData)
            }
        }

        flushPaths()
    }
}
