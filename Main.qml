//Main.qml
import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15



ApplicationWindow {
    width: 1200
    height: 700
    visible: true
    title: "Home"
    //flags: Qt.FramelessWindowHint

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
                                       spacing: 30

            width: 1200
            height: 700




                   RowLayout {
                       Layout.alignment: Qt.AlignTop
                       Layout.fillWidth: true
                            Layout.preferredHeight: 150
                          spacing: 40

                       ColumnLayout {
                           Layout.preferredWidth: 200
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
                           Layout.preferredWidth: 300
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
                           Layout.preferredWidth: 200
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
                   RowLayout {
                       Layout.fillWidth: true
                        Layout.preferredHeight: 100
                       spacing: 40


                       ColumnLayout {
                           Layout.preferredWidth: 200
                           Layout.fillHeight: true

                           Layout.alignment: Qt.AlignRight
                           spacing: 40

                       LayeredButton {
                                                  //Layout.preferredWidth: 200*0.6
                                                  Layout.fillWidth: true

                           alignment: "left"
                       }
                       }
                       Item {
                           Layout.fillWidth: true
                       }


                       ColumnLayout {
                           Layout.alignment: Qt.AlignHCenter
                           Layout.preferredWidth: 200
                           Layout.preferredHeight: 110
                       }
                       Item {
                           Layout.fillWidth: true
                       }

                       ColumnLayout {
                           Layout.preferredWidth: 200
                           Layout.fillHeight: true

                           Layout.alignment: Qt.AlignLeft
                           spacing: 40

                       LayeredButton {
                                                  //Layout.preferredWidth: 200*0.6
                                                  Layout.fillWidth: true

                           alignment: "right"
                       }
                       }

                   }
                   RowLayout {
                       Layout.fillWidth: true
                        Layout.preferredHeight: 450
                       spacing: 40
                   }



        }
    }




}
