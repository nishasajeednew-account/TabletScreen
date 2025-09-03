// LayeredButton.qml
import QtQuick 2.15
import QtQuick.Layouts 1.15

Item {
    id: root
    property string alignment: "right"  // "left" or "right"
    width: 200
    height: 160

    Rectangle {
        id: baseButton
        width: 250
        height: 100
        radius: 30
        color: "white"
        border.color: "#cccccc"

        Rectangle {
            id: overlayButton
            width: parent.width * 0.4
            height: parent.height * 0.9
            radius: 20
            color: "skyblue"

            anchors.verticalCenter: parent.verticalCenter
            anchors.right: alignment === "right" ? parent.right : undefined
            anchors.left: alignment === "left" ? parent.left : undefined
            anchors.margins: 10
        }
    }
}
