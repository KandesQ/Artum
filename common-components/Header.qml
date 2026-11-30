pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import QtQuick.Effects
import QtQuick.Controls.Basic

Rectangle {
    id: header

    height: 61
    color: "#383838"

    // Bottom Shadow
    layer.enabled: true
    layer.effect: MultiEffect {
        shadowEnabled: true
        shadowColor: Qt.rgba(0, 0, 0, 0.25)
        shadowBlur: 0.4
        shadowVerticalOffset: 4
        shadowHorizontalOffset: 0
    }

    // Bottom border
    Rectangle {
        anchors.left: header.left
        anchors.right: header.right
        anchors.bottom: header.bottom

        height: 1
        color: "#4C4C4C"
    }


    RowLayout {

        anchors.fill: header
        anchors.leftMargin: 25
        anchors.rightMargin: 25

        // Menu Bar
        TabBar {
            id: headerMenuBar

            spacing: 58

            Layout.preferredHeight: header.height

            Layout.alignment: Qt.AlignVCenter

            background: Rectangle {
                color: "transparent"
            }


            // Create Picture Option
            TabButton {
                id: createPictureTab

                anchors.verticalCenter: parent.verticalCenter

                width: implicitWidth

                // Active Option Line
                background: Rectangle {
                    width: createPictureTabContent.width
                    height: 2
                    radius: 1

                    anchors.horizontalCenter: createPictureTabContent.horizontalCenter
                    anchors.top: createPictureTabContent.bottom
                    anchors.topMargin: 18

                    color: createPictureTab.checked ? "#9DC5E5": "transparent"
                }

                contentItem: Row {
                    id: createPictureTabContent

                    spacing: 12

                    anchors.centerIn: createPictureTab

                    width: implicitWidth


                    Image {
                        source: "../assets/icons/Header/create-picture.svg"

                        // Setting Icon Color
                        layer.enabled: true
                        layer.effect: MultiEffect {
                            colorization: 1.0
                            colorizationColor: createPictureTab.checked ? "white" : "#AAAAAA"
                        }
                    }

                    Text {
                        text: "Создание картины"

                        color: createPictureTab.checked ? "white" : "#AAAAAA"
                        font.pixelSize: 14
                        font.weight: Font.Medium
                    }
                }
            }
        }
    }
}