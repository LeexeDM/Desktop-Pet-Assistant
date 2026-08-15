cmake_minimum_required(VERSION 3.16)

project("Desktop Pet-Assistant"
    VERSION 0.1
    LANGUAGES CXX
)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS
    Core
    Gui
    Widgets
    Network
)

add_executable(DesktopPetAssistant
    Recursos/Gestion.cpp

    Recursos/Animaciones/Animaciones.cpp
    Recursos/Audio/Audio.cpp
    Recursos/Configuracion/Configuracion.cpp
    Recursos/Graficos/Graficos.cpp
    Recursos/IA/IA.cpp
    Recursos/Mascota/Mascota.cpp

    Recursos/Animaciones/Animaciones.hpp
    Recursos/Audio/Audio.hpp
    Recursos/Configuracion/Configuracion.hpp
    Recursos/Graficos/Graficos.hpp
    Recursos/IA/IA.hpp
    Recursos/Mascota/Mascota.hpp
)

target_link_libraries(DesktopPetAssistant PRIVATE
    Qt6::Core
    Qt6::Gui
    Qt6::Widgets
    Qt6::Network
)