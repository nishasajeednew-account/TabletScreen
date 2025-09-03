//ValueButtons.qml

import QtQuick

Item {
    property int rectWidth : 0
    property int rectHeight : 0
    Rectangle {
        width : rectWidth
        height : rectHeight
        radius : 10
        gradient : Gradient {
            GradientStop { position : 0 ; color :"#4E9AD1"}
            GradientStop { position : 0.3 ; color :"#4E9AD1"}
            GradientStop { position : 0.31 ; color :"#FAFBFB"}
            GradientStop { position : 1 ; color :"#FAFBFB"}
        }
        color : "#FAFBFB"
        border.color: "#B2ADAB"
        Text {
            id : leftTopTextID
            text : "QB"
            font.bold: true
            font.pointSize: 14
            anchors.left : parent.left
            anchors.top : parent.top
            color : "#3D5767"
            anchors.leftMargin: 8
        }
        Text {
            id : rightTopTextID
            text : "mL/min"
            font.bold: true
            font.pointSize: 13
            anchors.right : parent.right
            anchors.top : parent.top
            color : "#528CB3"
            anchors.rightMargin: 8
            anchors.topMargin: 3
        }
        Text {
            width : implicitWidth
            height : implicitHeight
            id : subScriptText
            text : "400"
            font.pointSize: 40
            anchors.bottom: parent.bottom
            anchors.left : parent.left
            anchors.top : parent.bottom - 100
            anchors.leftMargin: 30
        }
        Text {
            id : superScriptText
            width : implicitWidth
            height : implicitHeight
            text : "420"
            font.pointSize: 14
            anchors.top : subScriptText.top
            anchors.left : subScriptText.right
            //anchors.bottom: subScriptText.verticalCenter

        }
    }
}
