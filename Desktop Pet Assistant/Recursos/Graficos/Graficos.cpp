// Graficos.cpp

// metemos qwidget porque el puto c++ no permite librerias compartidas

#include <QWidget>
#include <QApplication>
#include <QScreen>
#include <QGuiApplication>
#include "./Graficos.hpp"


// le creamos una ficha a iniciargraficos

void Graficos::IniciarGraficos()
{
    QSize resolucion = QGuiApplication::primaryScreen()->size();
    ventana.setAttribute(Qt::WA_TransparentForMouseEvents);
    ventana.setStyleSheet("background-color: rgba(0, 0, 0, 0);");
    ventana.setAttribute(Qt::WA_TranslucentBackground);
    ventana.setWindowFlag(Qt::FramelessWindowHint);
    ventana.resize(resolucion);
    ventana.show();
};
