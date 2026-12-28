import QtQuick
import QtQuick.Shapes
import "../../code/patterns.js" as Patterns

PatternBase {
    id: waves

    function rebuild() {
        drawWaves(0)
    }

    function updateFrame(time) {
        drawWaves(time)
    }

    function drawWaves(time) {
        var w = width
        var h = height
        if (w <= 0 || h <= 0) return

        resetPaths()

        var numWaves = density
        var waveSpacing = h / (numWaves + 1)
        var amplitude = waveSpacing * 0.4
        var wavelength = cellSize * 2
        var colorCount = colors.length
        var speed = 1.5

        for (var waveIdx = 0; waveIdx < numWaves; waveIdx++) {
            var baseY = waveSpacing * (waveIdx + 1)
            var colorIdx = waveIdx % colorCount
            var phase = time * speed + waveIdx * 0.8

            var pathData = "M 0 " + baseY
            var step = 8

            for (var x = 0; x <= w + step; x += step) {
                var y = baseY + amplitude * Math.sin((x / wavelength) * 2 * Math.PI + phase)
                pathData += " L " + x + " " + y
            }

            addStroke(colorIdx, pathData)
        }

        flushPaths()
    }
}
