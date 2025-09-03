//TrapezoidButton.qml
import QtQuick 2.15

Item {
    id: root
    property alias text: label.text
    property color baseColor: "white"
    property color headerColor: "skyblue"
    property int topWidth: 100
    property int bottomWidth: 50
    property int buttonHeight: 60
    property int headerHeight: 20
    property string dynamicValue: "Loading..."
    property string fixedValue: ""
    signal clicked

    width: Math.max(topWidth, bottomWidth)
    height: buttonHeight

    Canvas {
        id: canvas
        anchors.fill: parent
        onPaint: {
            var ctx = getContext("2d")
            ctx.clearRect(0, 0, width, height)

            // Base trapezoid (white)
            var topOffset = (width - topWidth) / 2
            var bottomOffset = (width - bottomWidth) / 2

            ctx.beginPath()
            ctx.moveTo(topOffset, 0)
            ctx.lineTo(topOffset + topWidth, 0)
            ctx.lineTo(bottomOffset + bottomWidth, buttonHeight)
            ctx.lineTo(bottomOffset, buttonHeight)
            ctx.closePath()
            ctx.fillStyle = baseColor
            ctx.fill()

            // Header trapezoid (sky blue)
            var headerTopOffset = topOffset
            var headerBottomOffset = bottomOffset
            var headerTopWidth = topWidth
            var headerBottomWidth = bottomWidth

            ctx.beginPath()
            ctx.moveTo(headerTopOffset, 0)
            ctx.lineTo(headerTopOffset + headerTopWidth, 0)
            ctx.lineTo(headerBottomOffset + headerBottomWidth, headerHeight)
            ctx.lineTo(headerBottomOffset, headerHeight)
            ctx.closePath()
            ctx.fillStyle = headerColor
            ctx.fill()
        }

        onWidthChanged: requestPaint()
        onHeightChanged: requestPaint()
    }

    Text {
        id: label
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top
        anchors.verticalCenter: parent.verticalCenter
        //anchors.topMargin: 5
        font.pointSize: 12
        color: "black"
    }

    Text {
        id: dynamicLabel
        text: root.dynamicValue
        anchors.horizontalCenter: parent.horizontalCenter
        //anchors.top: parent.Center
        anchors.verticalCenterOffset: headerHeight / 3
        anchors.verticalCenter: parent.verticalCenter
        font.pointSize: 12
        font.bold: true
        color: "black"
    }

    Text {
        id: fixedLabel
        text: root.fixedValue
        anchors.horizontalCenter: parent.horizontalCenter
        //anchors.top: parent.Bottom
        anchors.verticalCenterOffset: headerHeight - 0.4
        anchors.verticalCenter: parent.verticalCenter
        font.pointSize: 6
        font.bold: false
        color: "black"
    }


    MouseArea {
        anchors.fill: parent
        onClicked: root.clicked()
    }
}

