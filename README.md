# Simulador de acceso intraóseo en realidad virtual

**Simulación inmersiva de la inyección intraósea mediante realidad virtual: una experiencia de aprendizaje para estudiantes de Enfermería**

Trabajo Fin de Grado — Grado en Ingeniería Multimedia, Escuela Politécnica Superior, Universidad de Alicante.

- **Autor:** José Antonio Rodríguez Gil
- **Tutor:** José García Rodríguez · **Cotutor:** David Mulero Pérez

Simulador desarrollado en **Unreal Engine 5.8** (solo Blueprints) para practicar paso a paso la técnica de acceso intraóseo con un taladro tipo EZ-IO, pensado para la formación en emergencias. Se puede jugar con gafas de realidad virtual o con teclado y ratón.

## Qué incluye

- **Dos escenarios:** quirófano y ambulancia de soporte vital avanzado (SAMUR).
- **Modo práctica** (con guía y consejos en cada paso) y **modo examen** (sin límite de tiempo, pero se valora el tiempo y se penalizan los pasos saltados).
- **Perforación asistida o manual** (la manual, solo en VR: la aguja avanza empujando el taladro a lo largo del eje y se nota el "pop" al llegar a la médula).
- **Procedimiento completo en 13 objetivos:** elección de zona (tibia proximal o húmero proximal), desinfección, montaje de la aguja adecuada al caso clínico (15, 25 o 45 mm), perforación, aspiración, fijación, apósito, alargadera, inyección…
- **Casos clínicos** variados (edad, peso, tejido subcutáneo) que determinan la aguja correcta.
- **Vista de rayos X** de la pierna y del brazo.
- **Historial de intentos** con tiempos, fallos y resultado.
- Modelos propios del taladro y las agujas (réplica del EZ-IO hecha en Blender).

## Requisitos

- Unreal Engine **5.8**.
- Para VR: visor compatible con **OpenXR** a través de **SteamVR** (probado con HTC Vive Focus 3 conectado por VIVE Business Streaming).
- Sin visor se puede usar con teclado y ratón.

## Cómo abrirlo

1. Clona el repositorio (o descárgalo como ZIP desde *Code → Download ZIP*).
2. Abre `vrprueba.uproject` con Unreal Engine 5.8. La primera vez tardará un rato en compilar shaders.
3. El contenido del simulador está en `Content/DrillGame` (blueprints, mapas, modelos, interfaz y sonidos). El mapa de la ambulancia es `Content/DrillGame/Maps/L_Ambulancia`.

Para generar un ejecutable de Windows están `Empaquetar.bat` / `Empaquetar_en_UE.bat` (revisa la ruta de Unreal Engine dentro del archivo). En `Extras_build/` hay lanzadores y la guía de controles en VR (`GUIA_CONTROLES_VR.txt`).

## Controles en VR (resumen)

| Control | Acción |
|---|---|
| Gatillo | Pulsar botones con el láser, colocar el taladro, perforar, inyectar |
| Grip | Agarrar objetos (mientras se mantiene) |
| A / X | Montar o quitar la aguja, aspirar |
| Y / B / Menú | Pausa |
| Joystick derecho | Teletransporte (adelante) y ajuste de altura (izq./der.) |
| Joystick izquierdo | Movimiento suave y giro por pasos |
| Clic de joystick | Rayos X |

## Créditos de recursos de terceros

Modelos 3D usados bajo licencia Creative Commons:

- "Ambulance with Interior" (https://skfb.ly/pH6s7) by AxiØm — [CC BY-NC 4.0](http://creativecommons.org/licenses/by-nc/4.0/)
- "Hospital Table" (https://skfb.ly/oLtFJ) by Robin.Sasi.Kumar — [CC BY 4.0](http://creativecommons.org/licenses/by/4.0/)
- "Hospital Room" (https://skfb.ly/oBGIT) by Uğur Yakışık — [CC BY 4.0](http://creativecommons.org/licenses/by/4.0/)
- "Mah Leg" (https://skfb.ly/JRtW) by Bill Nguyen — [CC BY 4.0](http://creativecommons.org/licenses/by/4.0/)
- "Woman's Arm (No Texture)" (https://skfb.ly/ozZtA) by Arkify 3D — [CC BY 4.0](http://creativecommons.org/licenses/by/4.0/)
- "Syringe" (https://skfb.ly/o6HIF) by stfuaahil — [CC BY 4.0](http://creativecommons.org/licenses/by/4.0/)

Se usan además contenidos de las plantillas de Unreal Engine (plantilla VR / XRFramework) y recursos de Fab, sujetos a sus propias licencias.

## Uso

Proyecto académico publicado para consulta. Algunos recursos de terceros tienen licencia **no comercial**, por lo que el proyecto no puede usarse con fines comerciales.
