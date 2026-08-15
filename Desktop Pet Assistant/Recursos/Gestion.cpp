// Gestion.cpp

// metemos aplicaciones

#include <QApplication>
#include <QLabel>
#include <QDebug>
#include <QFile>
#include <QImage>
#include <QPixmap>
#include <QDir>
#include <QImageReader>

// referenciamos a los hpp (puto teclado de membrana, suerte que mañana me llega mi teclado mecanico)

#include "./Animaciones/Animaciones.hpp"
#include "./Audio/Audio.hpp"
#include "./Configuracion/Configuracion.hpp"
#include "./Graficos/Graficos.hpp"
#include "./IA/IA.hpp"
#include "./Mascota/Mascota.hpp"
#include "./GestorSkins/GestorSkins.hpp"


// fin de las referencias -w- 


// invocamos al aliado "main"
int main(int argc, char *argv[])
{
    QApplication app(argc, argv);
    QDir::setCurrent(QCoreApplication::applicationDirPath());

    Graficos img;

    img.IniciarGraficos();

    app.exec();

}

