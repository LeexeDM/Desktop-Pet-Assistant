// GestorSkins.cpp
#include "./GestorSkins.hpp"

// momento de roban ctrl+f9 como un goblin
void Skins::GoblinF9()
{

    #ifdef __linux__
        display = XOpenDisplay(nullptr);
        XGrabKey(Display*, XKeysymToKeycode(display, XK_F9), ControlMask, DefaultRootWindow(display), false, GrabModeAsync, GrabModeAsync)

    #elif _WIN32
        RegisterHotkey(nullptr, 19, MOD_CONTROL, VK_F9)

    #endif
}

void Skins::FichadePersonaje()
{

    #ifdef __linux__
        XEvent menulnx;
        XNextEvent(display, menulnx);
        if (menulnx.type == KeyPress)
            {

            }

    #elif _WIN32
        MSG menuwin;
        while(getmessage(&menuwin, nullptr, 0, 0));
        {
            if (menuwin.message == WM_HOTKEY)
        }

    #endif

}