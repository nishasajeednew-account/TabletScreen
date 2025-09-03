//Main.qml
import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15



ApplicationWindow {
                           id:win
    width: 1200
    height: 700
    visible: true
    title: "Home"
    flags: Qt.FramelessWindowHint

    Rectangle {
        anchors.fill: parent
        radius: 20
        border.color: "#d3d3d3"
        border.width: 2

        gradient: Gradient {
            GradientStop { position: 0.0; color: "#eeeeee" }  // outer soft gray
            GradientStop { position: 0.5; color: "#f9f9f9" }  // mid tone
            GradientStop { position: 1.0; color: "#ffffff" }  // center white
        }
        ColumnLayout {
                                   anchors.fill: parent
                                       //spacing: 30


                                       property int parentWidth: win.width
                                       property int parentHeight: win.height
                                       width: win.width
            height: win.height






                   RowLayout {
                       Layout.alignment: Qt.AlignTop
                       Layout.fillWidth: true
                            Layout.preferredHeight: parentHeight/6
                          spacing: 40

                       ColumnLayout {
                           Layout.preferredWidth: parentWidth/3
                          Layout.fillHeight: true

                          Layout.alignment: Qt.AlignRight
                          spacing: 40

                           SidePanel {
                               Layout.fillWidth: true
                               labelText: "Venous"
                               dynamicValue: "0"
                               initialReading: 0
                               finalReading: 100
                               lowerOptimum: 30
                               higherOptimum: 70
                           }
                       }
                       Item {
                           Layout.fillWidth: true
                       }
                       TrapezoidButton {
                           Layout.alignment: Qt.AlignHCenter|Qt.AlignTop
                           Layout.preferredWidth: parentWidth/3
                           Layout.preferredHeight: 110
                           topWidth: 300
                           bottomWidth: 150
                           buttonHeight: 80
                           headerHeight: 30
                            baseColor: "white"
                            headerColor: "skyblue"
                            text: "Welcome"
                            dynamicValue: "25°C"
                        }
                       Item {
                           Layout.fillWidth: true
                       }

                       ColumnLayout {
                           Layout.preferredWidth: parentWidth/3
                           Layout.fillHeight: true

                           Layout.alignment: Qt.AlignLeft
                           spacing: 40

                           SidePanel {
                               Layout.fillWidth: true
                               labelText: "Arteril"
                               dynamicValue: "0"
                               initialReading: -100
                               finalReading: 0
                               lowerOptimum: -70
                               higherOptimum: -30
                           }
                        }
                    }

                   // 🔸 Second Row: Layered Buttons
                   RowLayout{

                               Layout.preferredHeight:parentHeight/6
                               Layout.fillWidth: true
                               spacing:100

                               ColumnLayout {
                                   Layout.preferredWidth: parentWidth/3
                                   Layout.fillHeight: true
                                   Layout.alignment: Qt.AlignRight
                                   //Layout.leftMargin:10
                                   //spacing:40
                                       LayeredButton {
                                           Layout.fillWidth: true
                                           alignment:"left"



                                       }
                               }
                               Item {
                                   Layout.fillWidth: true
                               }
                               ColumnLayout{
                               Layout.alignment: Qt.AlignHCenter|Qt.AlignTop
                               Layout.preferredWidth: parentWidth/3
                               Layout.preferredHeight: 110
                               //spacing:40


                               }
                               Item {
                                   Layout.fillWidth: true
                               }

                               ColumnLayout {
                                   Layout.preferredWidth: parentWidth/3
                                   Layout.fillHeight: true
                                   Layout.alignment: Qt.AlignJustify
                                       //Qt.AlignLeft
                                   //Layout.leftMargin: 15
                                   //spacing:40
                                       LayeredButton {
                                           Layout.fillWidth: true
                                           alignment:"right"
                                       }
                               }
                           }



                   Item {
                               Layout.fillWidth: true
                               Layout.fillHeight: true

                               ColumnLayout {
                                   id: contentContainer
                                   anchors.fill: parent
                                   anchors.margins: 20
                                   spacing: 10

                                   RowLayout {
                                       Layout.fillWidth: true
                                       Layout.fillHeight: true
                                       spacing: 10

                                       Repeater {
                                           model: ListModel {
                                               ListElement { itemText: "Speed";    unitText: "m/s"; measurement: "42";  extra: "avg" }
                                               ListElement { itemText: "Weight";   unitText: "kg";  measurement: "76";  extra: "net" }
                                               ListElement { itemText: "Temp";     unitText: "°C";  measurement: "28";  extra: "room" }
                                               ListElement { itemText: "Pressure"; unitText: "bar"; measurement: "1.2"; extra: "abs" }
                                           }

                                           MeasurementRect {
                                               Layout.fillWidth: true
                                               //Layout.fillHeight: true
                                               //height: 250

                                               // bind model values to properties
                                               itemTextValue: model.itemText
                                               unitTextValue: model.unitText
                                               measurementTextValue: model.measurement
                                               extraTextValue: model.extra
                                           }
                                       }
                                   }
                                   //Chart View
                                   Rectangle{
                                                                  Layout.fillWidth: true
                                                                  Layout.fillHeight: true
                                                                  DialysisTabView {
                                                                      parentHeight: win.height /3
                                                                      parentWidth: win.width

                                                              }

                                   }


                           }
                           }


                   // ActionBar (fixed height, just above footer)
                           Rectangle {
                               Layout.fillWidth: true
                               Layout.preferredHeight: 100
                               color: "lightgray"

                               RowLayout {
                                   anchors.fill: parent
                                   spacing: 10
                                   Layout.alignment: Qt.AlignVCenter

                                   // Left corner button
                                   Rectangle {
                                       width: 100
                                       height: parent.height - 20   // top & bottom margin effect
                                       color: "transparent"         // no visible background
                                       anchors.verticalCenter: parent.verticalCenter
                                       anchors.leftMargin: 20       // left margin

                                       BlueButton {
                                           anchors.centerIn: parent
                                           caption: "Patient"
                                           iconSource: "qrc:/icons/patient.png"
                                           Layout.preferredWidth: 80
                                           Layout.fillHeight: true
                                       }
                                   }

                                   // Left spacer
                                   Item {
                                       //Layout.fillWidth: true
                                       Layout.preferredWidth: win.width * 0.02
                                   }
                                   // Separator
                                   Rectangle {
                                       width: 2
                                       Layout.fillHeight: true
                                       color: "#cccccc"  // light gray line
                                       radius: 20
                                   }


                                   // Center: Action buttons inside rectangles
                                   ActionBar {
                                       Layout.fillWidth: true
                                       Layout.fillHeight: true
                                   }
                                   // Separator
                                   Rectangle {
                                       width: 2
                                       Layout.fillHeight: true
                                       color: "#cccccc"  // light gray line
                                       radius: 20
                                   }

                                   // Right spacer
                                   Item {
                                       //Layout.fillWidth: true
                                       Layout.preferredWidth: win.width * 0.02
                                   }



                                   // Right corner button
                                   Rectangle {
                                       width: 100
                                       height: parent.height - 20   // top & bottom margin effect
                                       color: "transparent"         // no visible background
                                       anchors.verticalCenter: parent.verticalCenter
                                       anchors.rightMargin: 20       // left margin

                                       BlueButton {
                                           caption: "History"
                                           iconSource: "qrc:/icons/history.png"
                                           Layout.preferredWidth: 80
                                           Layout.fillHeight: true
                                           anchors.centerIn: parent
                                       }
                                   }
                               }
                           }

                           // Footer (dynamic height, full width)
                           Footer {
                               fontSize: 10
                               Layout.fillWidth: true
                               Layout.preferredHeight: 25//win.height * 0.05
                               color: "grey"
                           }


        }
    }




}
