// SidePanel.qml
import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import QtQuick.Shapes 1.15

Item {
    id: root
    property string labelText: "Left"
    property string dynamicValue: "42"
    property int initialReading: 0
    property int finalReading: 0
    property int sliderReading:(initialReading + finalReading)/2
    property int lowerOptimum:intialReading
    property int higherOptimum:finalReading



    width: 200
    height: 200

    ColumnLayout {
        anchors.fill: parent
        spacing: 10



        Item {
            Layout.alignment: Qt.AlignHCenter
            Layout.preferredWidth: 250
            Layout.preferredHeight: 100

            Rectangle {
                id: redBackground
                width: parent.width
                height: parent.height
                radius: 15
                color: "red"


                // 🎚️ Slider at the bottom of green rectangle
                    Slider {
                        id: venousGauge
                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.bottom: parent.bottom
                        height: 40
                        from: initialReading
                        to: finalReading
                        value: sliderReading
                        z: 2  // Ensure it's above green but below red if needed
                    }

                   /* Item {
                        anchors.bottom: venousGauge.top
                        anchors.left: (redBackground.width/10) * 3///greenOverlay.left
                        //anchors.right: (redBackground.width/10) * 7//greenOverlay.right
                        height:20*/

                        RowLayout{
                            Layout.fillWidth: parent
                            //anchors.left: parent.left
                            //spacing: greenOverlay.width-30
                            anchors.left: parent.left
                            anchors.right: parent.right
                            anchors.baseline: venousGauge.top

                            Text {
                                /*text: "\u25C0"  // ◀ arrow pointing left
                                font.pointSize: 12
                                color: "white"*/
                                text: lowerOptimum.toString()
                               font.pointSize: 12
                               color: "white"
                               //Layout.alignment: Qt.al
                               anchors.baseline: greenOverlay.BottomLeft
                               anchors.bottom: venousGauge.top
                            }
                            Item { Layout.fillWidth: true }

                            Text {
                                text: higherOptimum.toString()
                                font.pointSize: 12
                                color: "white"
                            }

                        /*Row {
                            anchors.right: parent.right
                            spacing: 4


                        Text {
                            text: higherOptimum.toString()
                           font.pointSize: 12
                           color: "white"
                           //anchors.left: parent.left
                           //anchors.verticalCenter: parent.verticalCenter

                        }

                        Item { Layout.fillWidth: true }

                        Text {

                           font.pointSize: 12
                           color: "white"
                           anchors.right: parent.right
                           anchors.verticalCenter: parent.verticalCenter

                        }
                    }*/
                        z:3
                }





                // 🟩 Green overlay with same size and higher z-index
                Rectangle {
                    id: greenOverlay
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: parent.width*0.6
                    height: parent.height
                    //radius: 25
                    color: "green"
                    z: 1  // Ensure it's above red

                    // 🔺 Trapezoid at the top
                    TrapezoidButton {
                        id: trapezoid
                        anchors.top: parent.top
                        anchors.horizontalCenter: parent.horizontalCenter
                        topWidth: parent.width
                        bottomWidth: parent.width * 0.5
                        buttonHeight: parent.height * 0.6
                        headerHeight: buttonHeight * 0.3
                        baseColor: "white"
                        headerColor: "skyblue"
                        text: root.labelText

                        dynamicValue: (Math.round(venousGauge.value)).toString()
                        fixedValue: " mmHg"

                    }
                }


            }
        }
    }
}
