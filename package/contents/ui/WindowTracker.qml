import QtQuick
import org.kde.taskmanager as TaskManager

// Tracks whether the wallpaper is covered by maximized/fullscreen windows
// or by a configurable percentage of visible window area.
Item {
    id: tracker

    property bool covered: false
    property bool anyMaximized: false
    property real coveragePercent: 0.0
    property int threshold: 85
    property bool enabled: true

    signal coverageChanged()

    TaskManager.TasksModel {
        id: tasksModel
        filterByScreen: true
        filterByCurrentActivity: true
        filterByVirtualDesktop: true
        filterByNotMinimized: true

        onDataChanged: tracker.scheduleRecompute()
        onRowsInserted: tracker.scheduleRecompute()
        onRowsRemoved: tracker.scheduleRecompute()
        onModelReset: tracker.scheduleRecompute()
    }

    // Coalesce rapid model changes into a single recompute per event-loop cycle
    Timer {
        id: recomputeTimer
        interval: 0
        repeat: false
        onTriggered: tracker.recompute()
    }

    function scheduleRecompute() {
        if (!enabled) return
        recomputeTimer.restart()
    }

    function recompute() {
        if (!enabled) {
            covered = false
            anyMaximized = false
            coveragePercent = 0.0
            return
        }

        var count = tasksModel.count
        var screenGeometry = Qt.application.screens.length > 0 ? Qt.application.screens[0].geometry : Qt.rect(0, 0, 1920, 1080)
        var screenArea = screenGeometry.width * screenGeometry.height
        var maximized = false
        var coveredRects = []

        for (var i = 0; i < count; i++) {
            var idx = tasksModel.index(i, 0)
            var isWindow = tasksModel.data(idx, TaskManager.AbstractTasksModel.IsWindowRole)
            if (isWindow !== true) continue

            var isMinimized = tasksModel.data(idx, TaskManager.AbstractTasksModel.IsMinimizedRole)
            if (isMinimized === true) continue

            var isMax = tasksModel.data(idx, TaskManager.AbstractTasksModel.IsMaximizedRole)
            var isFullscreen = tasksModel.data(idx, TaskManager.AbstractTasksModel.IsFullScreenRole)

            if (isMax === true || isFullscreen === true) {
                maximized = true
            }

            // Collect window geometry for coverage calculation
            var geometry = tasksModel.data(idx, TaskManager.AbstractTasksModel.GeometryRole)
            if (geometry && geometry.width > 0 && geometry.height > 0) {
                coveredRects.push(geometry)
            }
        }

        anyMaximized = maximized

        // Calculate coverage as union of window rectangles clipped to screen
        var unionArea = calculateUnionArea(coveredRects, screenGeometry)
        coveragePercent = screenArea > 0 ? (unionArea / screenArea) * 100.0 : 0.0

        var newCovered = maximized || (coveragePercent >= threshold)
        if (newCovered !== covered) {
            covered = newCovered
            coverageChanged()
        }
    }

    // Calculate the union area of rectangles clipped to bounds.
    // Uses a simple sweep-line approach over x-coordinates.
    function calculateUnionArea(rects, bounds) {
        if (rects.length === 0) return 0

        // Clip each rect to bounds
        var clipped = []
        for (var i = 0; i < rects.length; i++) {
            var r = rects[i]
            var x1 = Math.max(r.x, bounds.x)
            var y1 = Math.max(r.y, bounds.y)
            var x2 = Math.min(r.x + r.width, bounds.x + bounds.width)
            var y2 = Math.min(r.y + r.height, bounds.y + bounds.height)
            if (x2 > x1 && y2 > y1) {
                clipped.push({ x1: x1, y1: y1, x2: x2, y2: y2 })
            }
        }
        if (clipped.length === 0) return 0

        // Collect unique x coordinates
        var xs = []
        for (var j = 0; j < clipped.length; j++) {
            xs.push(clipped[j].x1)
            xs.push(clipped[j].x2)
        }
        xs.sort(function(a, b) { return a - b })

        // Remove duplicates
        var uniqueXs = [xs[0]]
        for (var k = 1; k < xs.length; k++) {
            if (xs[k] !== xs[k - 1]) uniqueXs.push(xs[k])
        }

        var totalArea = 0
        for (var m = 0; m < uniqueXs.length - 1; m++) {
            var xStart = uniqueXs[m]
            var xEnd = uniqueXs[m + 1]
            var width = xEnd - xStart
            if (width <= 0) continue

            // Find all y-intervals active in this x-slab
            var yIntervals = []
            for (var n = 0; n < clipped.length; n++) {
                var rect = clipped[n]
                if (rect.x1 <= xStart && rect.x2 >= xEnd) {
                    yIntervals.push({ y1: rect.y1, y2: rect.y2 })
                }
            }
            if (yIntervals.length === 0) continue

            // Merge y-intervals
            yIntervals.sort(function(a, b) { return a.y1 - b.y1 })
            var mergedHeight = 0
            var curY1 = yIntervals[0].y1
            var curY2 = yIntervals[0].y2
            for (var p = 1; p < yIntervals.length; p++) {
                if (yIntervals[p].y1 <= curY2) {
                    curY2 = Math.max(curY2, yIntervals[p].y2)
                } else {
                    mergedHeight += curY2 - curY1
                    curY1 = yIntervals[p].y1
                    curY2 = yIntervals[p].y2
                }
            }
            mergedHeight += curY2 - curY1
            totalArea += width * mergedHeight
        }

        return totalArea
    }

    onEnabledChanged: scheduleRecompute()
    onThresholdChanged: scheduleRecompute()
    Component.onCompleted: scheduleRecompute()
}
