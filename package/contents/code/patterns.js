.pragma library

// Seeded random number generator (mulberry32)
function seededRandom(seed) {
    var s = seed >>> 0
    return function() {
        s |= 0
        s = (s + 0x6D2B79F5) | 0
        var t = Math.imul(s ^ (s >>> 15), 1 | s)
        t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t
        return ((t ^ (t >>> 14)) >>> 0) / 4294967296
    }
}

// Linear interpolation
function lerp(a, b, t) {
    return a + (b - a) * t
}

// Clamp value between min and max
function clamp(v, min, max) {
    return Math.max(min, Math.min(max, v))
}

// Convert degrees to radians
function degToRad(deg) {
    return deg * Math.PI / 180.0
}

// Mix two colors
function mixColors(c1, c2, t) {
    // c1 and c2 are color values; in QML JS we work with them as objects
    // This is a simplified version - actual mixing happens in QML
    return t < 0.5 ? c1 : c2
}

// Get color from palette by index (cycles through)
function paletteColor(colors, index) {
    return colors[index % colors.length]
}

// Generate a path string for a polygon
function polygonPath(points, close) {
    if (points.length === 0) return ""
    var path = "M " + points[0].x + " " + points[0].y
    for (var i = 1; i < points.length; i++) {
        path += " L " + points[i].x + " " + points[i].y
    }
    if (close !== false) path += " Z"
    return path
}

// Generate a circle path using arcs
function circlePath(cx, cy, r) {
    return "M " + (cx - r) + " " + cy +
           " A " + r + " " + r + " 0 1 0 " + (cx + r) + " " + cy +
           " A " + r + " " + r + " 0 1 0 " + (cx - r) + " " + cy + " Z"
}

// Generate a line path
function linePath(x1, y1, x2, y2) {
    return "M " + x1 + " " + y1 + " L " + x2 + " " + y2
}

// Generate an arc path
function arcPath(cx, cy, r, startAngle, endAngle) {
    var start = degToRad(startAngle)
    var end = degToRad(endAngle)
    var x1 = cx + r * Math.cos(start)
    var y1 = cy + r * Math.sin(start)
    var x2 = cx + r * Math.cos(end)
    var y2 = cy + r * Math.sin(end)
    var largeArc = (endAngle - startAngle) > 180 ? 1 : 0
    var sweep = endAngle > startAngle ? 1 : 0
    return "M " + x1 + " " + y1 + " A " + r + " " + r + " 0 " + largeArc + " " + sweep + " " + x2 + " " + y2
}

// Generate a quadratic bezier curve
function quadPath(x1, y1, cx, cy, x2, y2) {
    return "M " + x1 + " " + y1 + " Q " + cx + " " + cy + " " + x2 + " " + y2
}

// Generate a cubic bezier curve
function cubicPath(x1, y1, c1x, c1y, c2x, c2y, x2, y2) {
    return "M " + x1 + " " + y1 + " C " + c1x + " " + c1y + " " + c2x + " " + c2y + " " + x2 + " " + y2
}

// Rotate a point around an origin
function rotatePoint(x, y, originX, originY, angleDeg) {
    var rad = degToRad(angleDeg)
    var cos = Math.cos(rad)
    var sin = Math.sin(rad)
    var dx = x - originX
    var dy = y - originY
    return {
        x: originX + dx * cos - dy * sin,
        y: originY + dx * sin + dy * cos
    }
}

// Calculate grid dimensions for a given cell size
function gridDimensions(width, height, cellSize) {
    return {
        cols: Math.ceil(width / cellSize) + 1,
        rows: Math.ceil(height / cellSize) + 1
    }
}
