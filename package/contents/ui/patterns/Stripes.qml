import QtQuick
import QtQuick.Shapes
import "../../code/patterns.js" as Patterns

PatternBase {
    id: stripes

    function rebuild() {
        drawStripes(0)
    }

    function updateFrame(time) {
        drawStripes(time)
    }

    function drawStripes(time) {
        var w = width
        var h = height
        if (w <= 0 || h <= 0) return

        resetPaths()

        var cs = cellSize
        var diag = Math.sqrt(w * w + h * h)
        var angleRad = Patterns.degToRad(angle)
        var offset = (time * 30) % (cs * 2)

        var dirX = Math.cos(angleRad)
        var dirY = Math.sin(angleRad)
        var perpX = -dirY
        var perpY = dirX

        var numStripes = Math.ceil(diag / cs) + 2
        var startOffset = -diag / 2 - cs + offset
        var colorCount = colors.length

        for (var i = 0; i < numStripes; i++) {
            var dist = startOffset + i * cs
            var cx = w / 2 + perpX * dist
            var cy = h / 2 + perpY * dist

            var halfLen = diag
            var halfWidth = cs / 2

            var p1x = cx - dirX * halfLen - perpX * halfWidth
            var p1y = cy - dirY * halfLen - perpY * halfWidth
            var p2x = cx + dirX * halfLen - perpX * halfWidth
            var p2y = cy + dirY * halfLen - perpY * halfWidth
            var p3x = cx + dirX * halfLen + perpX * halfWidth
            var p3y = cy + dirY * halfLen + perpY * halfWidth
            var p4x = cx - dirX * halfLen + perpX * halfWidth
            var p4y = cy - dirY * halfLen + perpY * halfWidth

            var pathData = "M " + p1x + " " + p1y +
                          " L " + p2x + " " + p2y +
                          " L " + p3x + " " + p3y +
                          " L " + p4x + " " + p4y + " Z"

            addFill(i % colorCount, pathData)
        }

        flushPaths()
    }
}
