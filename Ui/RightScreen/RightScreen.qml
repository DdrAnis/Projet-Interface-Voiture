import QtQuick 2.15
import QtLocation
import QtPositioning
import QtQuick.Controls

Rectangle{
    id: rightScreen
    anchors{
        right: parent.right
        top: parent.top
        bottom: bottomBar.top
    }
    color: "#C0C0C0"
    width: parent.width * 2/3

    Plugin {
            id: googlemapview
            name: "osm"
            PluginParameter{
                name: "osm.mapping.custom.host"
                value: "https://tile.openstreetmap.org/"
            }
        }

        Map {
            id: mapview
            anchors.fill: parent
            plugin: googlemapview
            center: QtPositioning.coordinate(48.8566, 2.3522) // Paris
            zoomLevel: 14
            property geoCoordinate startCentroid
            activeMapType: mapview.supportedMapTypes[mapview.supportedMapTypes.length - 1]
}
        Image {
            id: lock

            anchors
            {
                top:parent.top
                left: parent.left
                margins: 20
            }

            width: parent.width / 30
            fillMode: Image.PreserveAspectFit
            source: ( gestionnaireSysteme.carLocked ? "qrc:/Ui/Image/fermer.png" : "qrc:/Ui/Image/ouvert.png")

            MouseArea{
                anchors.fill: parent
                onClicked: gestionnaireSysteme.setCarLocked (!gestionnaireSysteme.carLocked)

            }
        }

}
