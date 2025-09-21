import QtQuick 2.12

Rectangle {
    id: root
    width: 120
    height: 40
    radius: 4
    color: mouseArea.pressed ? "#556b2f" : "#3c4a3c"
    border.color: "#a0ff70"
    border.width: 2

    property alias text: label.text        // 对外暴露按钮文字
    signal clicked()                       // 对外暴露点击信号

    Text {
        id: label
        anchors.centerIn: parent
        color: "#ffffff"
        font.pixelSize: 18
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        onClicked: root.clicked()
    }
}
