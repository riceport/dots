import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import qs.modules.common
import qs.modules.common.widgets
import qs.services

PanelWindow {
    id: root

    readonly property int shadowMargin: 24

    visible: WindowsTerminalTheme.promptVisible
    color: "transparent"
    WlrLayershell.namespace: "quickshell:terminalThemePrompt"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.OnDemand
    exclusionMode: ExclusionMode.Ignore
    implicitWidth: card.width + root.shadowMargin * 2
    implicitHeight: card.height + root.shadowMargin * 2

    StyledRectangularShadow {
        target: card
    }

    Rectangle {
        id: card

        x: root.shadowMargin
        y: root.shadowMargin
        width: 480
        height: body.implicitHeight + 48
        radius: 28
        color: Appearance.m3colors.m3surfaceContainer
        border.width: 1
        border.color: Appearance.m3colors.m3outlineVariant

        ColumnLayout {
            id: body

            anchors.fill: parent
            anchors.margins: 24
            spacing: 20

            RowLayout {
                Layout.fillWidth: true
                spacing: 16

                Rectangle {
                    Layout.alignment: Qt.AlignTop
                    implicitWidth: 52
                    implicitHeight: 52
                    radius: 16
                    color: Appearance.m3colors.m3primaryContainer

                    MaterialSymbol {
                        anchors.centerIn: parent
                        text: "terminal"
                        iconSize: 28
                        color: Appearance.m3colors.m3onPrimaryContainer
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 6

                    StyledText {
                        Layout.fillWidth: true
                        text: Translation.tr("Use %1's terminal?").arg(WindowsTerminalTheme.terminalName)
                        font.pixelSize: Appearance.font.pixelSize.larger
                        font.weight: Font.DemiBold
                        color: Appearance.m3colors.m3onSurface
                        wrapMode: Text.WordWrap
                    }

                    StyledText {
                        Layout.fillWidth: true
                        text: Translation.tr("Its prompt and colors follow your wallpaper. Keep yours and Riceport won't touch your terminal. You can change this later in Global settings.")
                        color: Appearance.m3colors.m3onSurfaceVariant
                        wrapMode: Text.WordWrap
                        lineHeight: 1.15
                    }

                    Row {
                        Layout.topMargin: 6
                        spacing: 6

                        Repeater {
                            model: [Appearance.m3colors.m3primary, Appearance.m3colors.m3secondary, Appearance.m3colors.m3tertiary,
                                Appearance.m3colors.m3primaryContainer, Appearance.m3colors.m3secondaryContainer,
                                Appearance.m3colors.m3tertiaryContainer, Appearance.m3colors.m3error]

                            Rectangle {
                                required property color modelData
                                width: 14
                                height: 14
                                radius: 7
                                color: modelData
                                border.width: 1
                                border.color: Qt.rgba(1, 1, 1, 0.08)
                            }
                        }
                    }
                }
            }

            RowLayout {
                Layout.alignment: Qt.AlignRight
                spacing: 8

                DialogButton {
                    buttonText: Translation.tr("Keep mine")
                    onClicked: WindowsTerminalTheme.choose(false)
                }

                DialogButton {
                    buttonText: Translation.tr("Use %1's").arg(WindowsTerminalTheme.terminalName)
                    colBackground: Appearance.colors.colPrimary
                    colBackgroundHover: Appearance.colors.colPrimaryHover
                    colRipple: Appearance.colors.colPrimaryActive
                    colEnabled: Appearance.colors.colOnPrimary
                    onClicked: WindowsTerminalTheme.choose(true)
                }
            }
        }
    }
}
