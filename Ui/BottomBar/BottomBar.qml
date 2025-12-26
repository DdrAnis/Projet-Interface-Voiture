import QtQuick 2.15

Rectangle {
  id: bottomBar
  anchors {
      left : parent.left
      right : parent.right
      bottom : parent.bottom
  }
  color: "black"
  height: parent.height / 12

  Image {
    id: telephone
     anchors
     {
       verticalCenter : parent.verticalCenter
       horizontalCenter : parent.horizontalCenter
       horizontalCenterOffset: -50
     }
    height: parent.height * .60
    fillMode: Image.PreserveAspectFit
    source: "qrc:/Ui/Image/telephone.png"
  }

  Image {
    id: messages
    anchors
    {
      verticalCenter : parent.verticalCenter
      horizontalCenter : parent.horizontalCenter
      horizontalCenterOffset: +20
    }
   height: parent.height * .60
   fillMode: Image.PreserveAspectFit
    source: "qrc:/Ui/Image/messages.png"
  }

  Image {
    id: settings
    anchors
    {
      verticalCenter : parent.verticalCenter
      horizontalCenter : parent.horizontalCenter
      horizontalCenterOffset: +90
    }
   height: parent.height * .65
   fillMode: Image.PreserveAspectFit
    source: "qrc:/Ui/Image/settings.png"
  }

  Image {
    id: musique
    anchors
    {
      verticalCenter : parent.verticalCenter
      horizontalCenter : parent.horizontalCenter
      horizontalCenterOffset: +160
    }
   height: parent.height * .65
   fillMode: Image.PreserveAspectFit
    source: "qrc:/Ui/Image/musique.png"
  }

  Image {
    id: radio
    anchors
    {
      verticalCenter : parent.verticalCenter
      horizontalCenter : parent.horizontalCenter
      horizontalCenterOffset: +230
    }
   height: parent.height * .65
   fillMode: Image.PreserveAspectFit
    source: "qrc:/Ui/Image/radio.png"
  }

  Image {
    id: calendrier
    anchors
    {
      verticalCenter : parent.verticalCenter
      horizontalCenter : parent.horizontalCenter
      horizontalCenterOffset: +300
    }
   height: parent.height * .65
   fillMode: Image.PreserveAspectFit
    source: "qrc:/Ui/Image/calendrier.png"
  }
}
