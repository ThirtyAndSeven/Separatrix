import QtQuick
import QtQuick.Shapes
import "../../code/patterns.js" as Patterns

PatternBase {
    id: truchet

    function rebuild() {
        drawTruchet(0)
    }

    function updateFrame(time) {
        drawTruchet(time)
    }

    function drawTruchet(time) {
        var w = width
        var h = height
        if (w <= 0 || h <= 0) return

        resetPaths()

        var cs = cellSize
        var grid = Patterns.gridDimensions(w, h, cs)
        var rng = Patterns.seededRandom(seed)
        var colorCount = colors.length
        var half = cs / 2
        var radius = cs / 2

        // Precompute tile orientations
        var tiles = []
        for (var row = 0; row < grid.rows; row++) {
            tiles[row] = []
            for (var col = 0; col < grid.cols; col++) {
                tiles[row][col] = rng() > 0.5 ? 0 : 1
            }
        }

        // Animate: slowly flip tiles over time
        var flipPhase = Math.floor(time * 0.3)

        for (var row = 0; row < grid.rows; row++) {
            for (var col = 0; col < grid.cols; col++) {
                var x = col * cs
                var y = row * cs

                var orientation = tiles[row][col]
                // Animate some tiles flipping
                if ((col + row + flipPhase) % 7 === 0) {
                    orientation = 1 - orientation
                }

                var colorIdx = (col * 3 + row * 7) % colorCount

                if (orientation === 0) {
                    // Arc top-left to bottom-right (quarter circles at top-right and bottom-left)
                    // Top-right corner arc
                    var arc1 = "M " + (x + cs) + " " + y +
                               " A " + radius + " " + radius + " 0 0 1 " + (x + half) + " " + (y + half) +
                               " A " + radius + " " + radius + " 0 0 1 " + x + " " + (y + cs)
                    // Bottom-left corner arc  
                    var arc2 = "M " + x + " " + y +
                               " A " + radius + " " + radius + " 0 0 1 " + (x + half) + " " + (y + half) +
                               " A " + radius + " " + radius + " 0 0 1 " + (x + cs) + " " + (y + cs)
                    addStroke(colorIdx, arc1)
                    addStroke((colorIdx + 1) % colorCount, arc2)
                } else {
                    // Arc top-right to bottom-left (quarter circles at top-left and bottom-right)
                    // Top-left corner arc
                    var arc3 = "M " + x + " " + y +
                               " A " + radius + " " + radius + " 0 0 1 " + (x + half) + " " + (y + half) +
                               " A " + radius + " " + radius + " 0 0 1 " + (x + cs) + " " + y
                    // Bottom-right corner arc
                    var arc4 = "M " + (x + cs) + " " + (y + cs) +
                               " A " + radius + " " + radius + " 0 0 1 " + (x + half) + " " + (y + half) +
                               " A " + radius + " " + radius + " 0 0 1 " + x + " " + (y + cs)
                    addStroke(colorIdx, arc3)
                    addStroke((colorIdx + 1) % colorCount, arc4)
                }
            }
        }

        flushPaths()
    }
}
