#!/bin/bash

# ========================================
# CONFIGURACIÓN
# ========================================

mkdir -p ../Logs
mkdir -p ../Error_Logs
mkdir -p ../Builds

# Fecha y hora de inicio del build
FECHA=$(date +"%Y-%m-%d_%H-%M-%S")

# Archivos de log
LOG="../Logs/build_$FECHA.txt"
ERROR_LOG="../Error_Logs/error_$FECHA.txt"

# Carpetas de build
BUILD_TEMP="../Bin_temp"
BUILD_FINAL="../Bin"

# ========================================
# BUILD
# ========================================

{
    echo "========================================"
    echo "       BUILD DE DESKTOP PET-ASSISTANT"
    echo "========================================"
    echo "Fecha de inicio: $(date)"
    echo

    # ----------------------------------------
    # Limpiar build temporal anterior
    # ----------------------------------------

    echo "Preparando entorno..."

    if [ -d "$BUILD_TEMP" ]; then
        echo "Eliminando build temporal anterior..."
        rm -rf "$BUILD_TEMP"
    fi

    echo
    echo "Empezando buildeo..."
    echo

    # ----------------------------------------
    # Compilar
    # ----------------------------------------

    if cmake -S . -B "$BUILD_TEMP" && cmake --build "$BUILD_TEMP"; then

        echo
        echo "Compilación terminada correctamente."
        echo

        # ----------------------------------------
        # Preparar build
        # ----------------------------------------

        echo "Copiando recursos..."

        cp -r "./Skins" "$BUILD_TEMP/"

        # ----------------------------------------
        # Fecha REAL de creación de la versión
        # ----------------------------------------

        FECHA_BUILD=$(date +"%Y-%m-%d_%H-%M-%S")

        VERSION="../Builds/$FECHA_BUILD"

        echo
        echo "Guardando versión..."
        echo "Versión: $FECHA_BUILD"

        mkdir -p "$VERSION"

        cp "$BUILD_TEMP/DesktopPetAssistant" "$VERSION/"
        cp -r "$BUILD_TEMP/Skins" "$VERSION/"

        # Información de la versión
        {
            echo "========================================"
            echo "DESKTOP PET-ASSISTANT"
            echo "========================================"
            echo "Build: $FECHA_BUILD"
            echo "Fecha: $(date)"
        } > "$VERSION/build_info.txt"

        # ----------------------------------------
        # Reemplazar versión actual
        # ----------------------------------------

        echo
        echo "Actualizando build actual..."

        if [ -d "$BUILD_FINAL" ]; then
            rm -rf "$BUILD_FINAL"
        fi

        mv "$BUILD_TEMP" "$BUILD_FINAL"

        # ----------------------------------------
        # Limpiar archivos de CMake
        # ----------------------------------------

        echo "Limpiando archivos de CMake..."

        rm -rf "$BUILD_FINAL/CMakeFiles/"
        rm -f "$BUILD_FINAL/CMakeCache.txt"
        rm -f "$BUILD_FINAL/Makefile"
        rm -f "$BUILD_FINAL/cmake_install.cmake"

        # ----------------------------------------
        # ÉXITO
        # ----------------------------------------

        echo
        echo "========================================"
        echo "BUILD COMPLETADO CORRECTAMENTE"
        echo "========================================"
        echo
        echo "Build actual:"
        echo "$BUILD_FINAL"
        echo
        echo "Versión guardada:"
        echo "$VERSION"

        exit 0

    else

        # ----------------------------------------
        # ERROR
        # ----------------------------------------

        echo
        echo "========================================"
        echo "ERROR: EL BUILD FALLO"
        echo "========================================"
        echo
        echo "El build actual NO fue modificado."
        echo "El build temporal será eliminado."

        rm -rf "$BUILD_TEMP"

        exit 1
    fi

} 2>&1 | tee "$LOG"

# Recuperar el código de salida del bloque anterior
EXIT_CODE=${PIPESTATUS[0]}

# Crear log de errores
grep -E "error:|Error:|ERROR:|fatal error:|warning:" "$LOG" > "$ERROR_LOG"

echo
echo "Log completo guardado en: $LOG"
echo "Log de errores guardado en: $ERROR_LOG"

exit $EXIT_CODE