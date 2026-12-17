// Copyright (C) 2026 Qt Group.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR GPL-3.0-only

import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Window 2.15

Window {
    // TODO: change the size to ensure it forms the standard business card ratio of approx 1:1.586
    // HINT: you may wish to use a binding

    id: root

    signal showDetails()

    width: 640
    minimumWidth: 640
    maximumWidth: 640
    height: 404
    minimumHeight: 404
    maximumHeight: 404
    visible: true
    title: qsTr("Business Card")
    onShowDetails: {
        normalInfo.visible = !normalInfo.visible;
        detailedInfo.visible = !detailedInfo.visible;
    }

    ContactInfo {
        // this is one example instance of a ContactInfo inline Component
        // showing how the properties are populated.

        id: myContactInfo

        name: "Your Name"
        photo: Qt.resolvedUrl("IDPhoto.png")
        occupation: "QML Enthusiast"
        company: "Indie Soft"
        address: "Candy Cane Lane"
        country: "North Pole"
        phone: "+01 2345 567 890"
        email: "email@server.com"
        webSite: "https://www.qt.io"
    }

    /* Your solution should contain these key features:

        - A Text element for each of the ContactInfo properties.
        - The name and photo image should be shown all the time.
        - These should be grouped into two categories "Basic Info" and "Details".
        - Create a button using a MouseArea or TapHandler that can be used to
          toggle between showing the two categories of information.
        - Use a larger font size for the name
    */
    Rectangle {
        id: business_card

        anchors.fill: parent
        anchors.margins: 10
        border.color: "#000000"
        border.width: 2
        radius: 10

        Text {
            id: name

            text: myContactInfo.name
            font.bold: true
            font.family: "SF Pro Display"
            font.pixelSize: 48
            anchors.top: parent.top
            anchors.topMargin: 10
            anchors.left: parent.left
            anchors.leftMargin: 10
        }

        Rectangle {
            id: photoCard

            color: "transparent"
            border.color: "black"
            border.width: 2
            radius: 10
            height: 192
            width: 192
            anchors.top: parent.top
            anchors.topMargin: 10
            anchors.right: parent.right
            anchors.rightMargin: 10

            Image {
                source: myContactInfo.photo
                fillMode: Image.PreserveAspectFit
                anchors.fill: parent
                anchors.margins: 5
            }

        }

        Rectangle {
            id: detailedInfo

            visible: false
            anchors.top: name.bottom
            anchors.topMargin: 10
            anchors.left: parent.left
            anchors.leftMargin: 10

            Text {
                id: address

                text: myContactInfo.address
                font.family: "SF Pro Display"
                font.pixelSize: 24
                anchors.top: parent.top
                anchors.left: parent.left
            }

            Text {
                id: country

                text: myContactInfo.country
                font.family: "SF Pro Display"
                font.pixelSize: 24
                anchors.top: address.bottom
                anchors.topMargin: 10
                anchors.left: parent.left
            }

            Text {
                id: phone

                text: myContactInfo.phone
                font.family: "SF Pro"
                font.pixelSize: 18
                anchors.top: country.bottom
                anchors.topMargin: 10
                anchors.left: parent.left
            }

            Text {
                id: email

                text: myContactInfo.email
                font.family: "SF Pro"
                font.pixelSize: 18
                anchors.top: phone.bottom
                anchors.topMargin: 10
                anchors.left: parent.left
            }

            Text {
                id: webSite

                text: myContactInfo.webSite
                font.family: "SF Pro"
                font.pixelSize: 18
                anchors.top: email.bottom
                anchors.topMargin: 10
                anchors.left: parent.left
            }

        }

        Rectangle {
            id: normalInfo

            visible: true
            anchors.top: name.bottom
            anchors.topMargin: 10
            anchors.left: parent.left
            anchors.leftMargin: 10

            Text {
                id: occupation

                text: myContactInfo.occupation
                font.family: "SF Pro Display"
                font.pixelSize: 24
                anchors.top: parent.top
                anchors.left: parent.left
            }

            Text {
                id: company

                text: myContactInfo.company
                font.family: "SF Pro Display"
                font.pixelSize: 24
                anchors.top: occupation.bottom
                anchors.topMargin: 10
                anchors.left: parent.left
            }

        }

        Button {
            id: details

            text: "Details"
            height: 36
            width: 84
            font.pixelSize: 12
            anchors.left: parent.left
            anchors.leftMargin: 10
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 10
            onClicked: root.showDetails()

            contentItem: Text {
                text: details.text
                color: details.down ? "#FFFFFF" : "#000000"
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }

            background: Rectangle {
                color: details.down ? "#000000" : "#FFFFFF"
                border.color: details.down ? "#FFFFFF" : "#000000"
                border.width: 1
                radius: 24
            }

        }

    }

    component ContactInfo: QtObject {
        // This is a ContactInfo object which provides the properties to fill in.
        // You can create as many instances of this as you like with different property values.

        // show these properties all the time:
        property string name
        property url photo
        // Basic Info properties:
        property string occupation
        property string company
        // Detailed Info properties:
        property string address
        property string country
        property string phone
        property string email
        property string webSite
    }

}
