import QtQuick
import QtQuick.Controls
import qs.modules.common
import qs.modules.common.functions

ScrollBar {
    id: root

    policy: ScrollBar.AsNeeded
    leftPadding: horizontal ? Appearance.rounding.normal : 0
    rightPadding: leftPadding
    topPadding: vertical ? Appearance.rounding.normal : 0
    bottomPadding: topPadding
    active: hovered || pressed

    contentItem: Rectangle {
        implicitWidth: root.horizontal ? root.visualSize : 4
        implicitHeight: root.vertical ? root.visualSize : 4
        radius: (root.vertical ? width : height) / 2
        color: Appearance.colors.colOnSurfaceVariant
        
        opacity: root.policy === ScrollBar.AlwaysOn || (root.active && root.size < 1.0) ? 0.5 : 0
        Behavior on opacity {
            NumberAnimation {
                duration: 350
                easing.type: Appearance.animation.elementMoveFast.type
                easing.bezierCurve: Appearance.animation.elementMoveFast.bezierCurve
            }
        }
    }
}
