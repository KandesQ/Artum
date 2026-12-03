pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import QtQuick.Effects
import QtQuick.Controls.Basic

Rectangle {
    id: header

    // Instantiate text metrics for language view delegates
    TextMetrics {
        id: languageListViewDelegateTextMetrics
        font.pixelSize: 14
        font.weight: Font.Medium
    }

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

            spacing: 35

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

            // Edit picture option
            TabButton {
                id: editPictureTab

                anchors.verticalCenter: parent.verticalCenter

                width: implicitWidth

                // Active Option Line
                background: Rectangle {
                    width: editPictureTabContent.width
                    height: 2
                    radius: 1

                    anchors.horizontalCenter: editPictureTab.horizontalCenter
                    anchors.top: editPictureTab.bottom
                    anchors.topMargin: 12

                    color: editPictureTab.checked ? "#9DC5E5": "transparent"
                }

                contentItem: Row {
                    id: editPictureTabContent

                    spacing: 12

                    width: implicitWidth

                    anchors.centerIn: editPictureTab

                    Image {
                        source: "../assets/icons/Header/square-pen.svg"

                        // Setting Icon Color
                        layer.enabled: true
                        layer.effect: MultiEffect {
                            colorization: 1.0
                            colorizationColor: editPictureTab.checked ? "white": "#AAAAAA"
                        }
                    }

                    Text {
                        text: "Редактирование картины"
                        font.weight: Font.Medium
                        font.pixelSize: 14
                        color: editPictureTab.checked ? "white": "#AAAAAA"
                    }
                }
            }
        }

        // Spacer
        Item {
            Layout.fillWidth: true
        }

        // Language Selector
        RowLayout {

            Layout.preferredWidth: implicitWidth

            spacing: 16

            Text {
                text: "Язык интерфейса:"

                color: "#AAAAAA"
                font.weight: Font.Medium
                font.pixelSize: 14
            }

            ComboBox {
                id: languageList

                leftPadding: 12
                topPadding: 7
                bottomPadding: 7
                rightPadding: languageList.indicator.width + 10 + 12 // indicator width + indicator margin + desired rightPadding

                spacing: 10

                model: ["Русский"]

                currentIndex: 0

                // Styling language switcher area
                background: Rectangle {
                    color: "#323232"

                    anchors.bottomMargin: 5
                    anchors.topMargin: 5

                    anchors.leftMargin: 10
                    anchors.rightMargin: 10

                    radius: 5

                    border.color: "#4C4C4C"
                    border.width: 1
                }

                // Customizing indicator
                indicator: Image {
                    source: "../assets/icons/Header/chevron-down.svg"

                    anchors.rightMargin: 12

                    anchors.right: parent.right
                    anchors.verticalCenter: parent.verticalCenter

                    // Setting icon color
                    layer.enabled: true
                    layer.effect: MultiEffect {
                        colorization: 1.0
                        colorizationColor: "#AAAAAA"
                    }

                    rotation: languageList.popup.visible ? 180: 0
                }

                // Styling switcher text
                contentItem: Text {
                    color: "#AAAAAA"
                    font.pixelSize: 14
                    font.weight: Font.Medium

                    verticalAlignment: Text.AlignVCenter

                    text: languageList.displayText
                }

                popup: Popup {
                    id: languageListPopup

                    y: languageList.height + 4
                    x: languageList.width - width

                    topPadding: 12
                    bottomPadding: 12
                    leftPadding: 10
                    rightPadding: 10

                    implicitWidth: leftPadding + languageListView.implicitWidth + rightPadding

                    contentItem: ListView {
                        id: languageListView
                        spacing: 2
                        clip: true

                        // To create dependency from delegate sizes, find max delegate size and make it the size of language list view
                        implicitWidth: {
                            let maxTextWidth = 0

                            for (let language of languageList.model) {
                                languageListViewDelegateTextMetrics.text = language

                                let delegateWidth = 15 + languageListViewDelegateTextMetrics.width + 15

                                maxTextWidth = Math.max(maxTextWidth , delegateWidth)
                            }

                            return maxTextWidth
                        }

                        implicitHeight: Math.min(contentHeight, 125)
                        model: languageList.popup.visible ? languageList.delegateModel : null
                        currentIndex: languageList.highlightedIndex
                    }

                    background: Rectangle {
                        color: "#323232"
                        radius: 10
                    }
                }

                delegate: ItemDelegate {
                    id: delegate

                    required property var model
                    required property int index

                    topPadding: 7
                    bottomPadding: 7

                    width: languageListView.width

                    implicitHeight: topPadding + contentItem.implicitHeight + bottomPadding

                    background: Rectangle {
                        color: delegate.highlighted ? "#464646": "transparent"
                        radius: 5
                    }

                    contentItem: Text {
                        text: delegate.model[languageList.textRole]
                        font.pixelSize: 14
                        font.weight: Font.Medium
                        color: "#AAAAAA"
                    }
                    highlighted: languageList.highlightedIndex === index
                }
            }
        }
    }
}