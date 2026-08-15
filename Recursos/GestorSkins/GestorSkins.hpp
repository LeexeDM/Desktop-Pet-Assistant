// GestorSkins.hpp

    #ifdef __linux__
        #include <X11/Xlib.h>
        #include <X11/keysym.h>

    #elif _WIN32
        #include <windows.h>
    
    #endif
// no habia escuchado la clase "Skins" sera una nueva clase que WOTC metio para 5.5e?
class Skins
{

    public:
        void GoblinF9();

        void FichadePersonaje();

        #ifdef __linux__
            private:
                Display* display;

        #endif
};