import QtQuick 2.12
import QtQuick.Window 2.12
import QtQuick.Layouts 1.14
import QtQuick.Controls 2.13
Window {
    visible: true
    visibility: Window.Maximized
//    width: 640
//    height: 480
    title: "Demo"

    //设计基准尺寸
    property int designWidth: 640
    property int designHeight : 480

    property real scaleFactor: Math.min(width / designWidth, height / designHeight)

    Rectangle{
        id: rootContent
        width: designWidth
        height: designHeight
        anchors.centerIn: parent
        scale: scaleFactor


    
        Row {
            id: row
            anchors.fill: parent

            Rectangle {
                id: rectangle1
                width: 150
                height: 480
//                Layout.preferredWidth: 150
//                Layout.fillHeight: true
                color: "#2b2f33"

                Column {
                    id: column
                    anchors.centerIn: parent
                    spacing: 20

                    Button{
                        text:"界面1"
                        onClicked: stackView.currentIndex = 0
                    }
                    Button{
                        text:"界面2"
                        onClicked: stackView.currentIndex = 1
                    }
                }
            }

            Rectangle {
                id: rectangle2
                width: 490
                height: 480
//                Layout.fillWidth: true
//                Layout.fillHeight: true
                color: "#1c1f22"


                Loader{
                    id: stackView
                    anchors.fill: parent
                    sourceComponent: page1
                    property int currentIndex: 0
                    anchors.rightMargin: 0
                    anchors.bottomMargin: 0
                    anchors.leftMargin: 0

                    onCurrentIndexChanged: {
                        if(currentIndex ===0) sourceComponent = page1
                        else if (currentIndex === 1) sourceComponent = page2
                    }
                }

                Component {
                    id: page1
                    Rectangle{
                        anchors.fill: parent
                        color: "#334455"
                        Text{
                            anchors.centerIn: parent
                            text: "界面1"
                            color: "white"
                            font.pixelSize: 24
                        }
                    }
                }
                Component {
                    id: page2
                    Rectangle{
                        anchors.fill: parent
                        color: "#334455"
//                        Text{
//                            anchors.centerIn: parent
//                            text: "界面2"
//                            color: "white"
//                            font.pixelSize: 24
//                        }
                        Column {
                            anchors.centerIn: parent
                            spacing: 15

                            Text { text: "主机参数信息"; color: "white"; font.pixelSize: 28 }

                            Row {
                                spacing: 10
                                Text { text: "CPU: "; color: "#a0ff70"; font.pixelSize: 20 }
                                Text { text: "Intel Xeon E5-2678 v3"; color: "white"; font.pixelSize: 20 }
                            }

                            Row {
                                spacing: 10
                                Text { text: "内存: "; color: "#a0ff70"; font.pixelSize: 20 }
                                Text { text: "32 GB DDR4"; color: "white"; font.pixelSize: 20 }
                            }

                            Row {
                                spacing: 10
                                Text { text: "硬盘: "; color: "#a0ff70"; font.pixelSize: 20 }
                                Text { text: "1 TB SSD"; color: "white"; font.pixelSize: 20 }
                            }

                            Row {
                                spacing: 10
                                Text { text: "操作系统: "; color: "#a0ff70"; font.pixelSize: 20 }
                                Text { text: "Ubuntu 20.04"; color: "white"; font.pixelSize: 20 }
                            }
                        }
                    }


                }
            }
        }
    }
}

/*##^##
Designer {
    D{i:0;autoSize:true;height:480;width:640}D{i:5;invisible:true}D{i:6;invisible:true}
D{i:4;invisible:true}D{i:3;anchors_height:400;anchors_width:200;anchors_x:0;anchors_y:0;invisible:true}
D{i:8;invisible:true}D{i:10;invisible:true}D{i:7;invisible:true}D{i:1;anchors_height:400;anchors_width:200;anchors_x:0;anchors_y:0;invisible:true}
}
##^##*/
