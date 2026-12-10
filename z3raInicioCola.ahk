
; ==========================================
; POE2 Script inicio cola
; AutoHotkey v1.1
;
; F6 - Activar
; F7 - Detener
; ==========================================

#NoEnv
#SingleInstance Force
SetBatchLines, -1

scriptActivo := false
intervalo := 500 ; <--- Tiempo entre pulsaciones en milisegundos

Gui, +AlwaysOnTop +ToolWindow -Caption +Border
Gui, Color, 191B20
Gui, Font, s10, Segoe UI
Gui, Font, s11 Bold cD5AD72, Segoe UI
Gui, Add, Text, x0 y12 w300 h25 Center, POE2 Script Inicio Cola
Gui, Font, s10 Bold cD5AD72, Segoe UI
Gui, Add, Button, x265 y8 w25 h25 gCerrarPrograma, X
Gui, Font, s8 c888888, Segoe UI
Gui, Add, Text, x15 y38 w270 h18 Center, AUTOMATIZACION DE COLA
Gui, Add, Progress, x20 y65 w260 h2 Background444444 cD5AD72, 100
Gui, Font, s22 Bold cAAAAAA, Segoe UI
Gui, Add, Text, x20 y85 w260 h45 vEstado Center, ● OFFLINE
Gui, Font, s9 c999999, Segoe UI
Gui, Add, Text, x20 y132 w260 h20 vSubEstado Center, Script detenido
Gui, Add, Progress, x20 y165 w260 h2 Background444444 cD5AD72, 100
Gui, Font, s9 Bold cD5AD72, Segoe UI
Gui, Add, Text, x20 y185 w260 h20 Center, CONFIGURACION
Gui, Font, s9 cCCCCCC, Segoe UI
Gui, Add, Text, x20 y215 w260 h22 vTextoIntervalo Center cD5AD72, % "INTERVALO ACTUAL: " intervalo " ms"
Gui, Font, s11 cFFFFFF, Segoe UI
Gui, Add, Edit, x55 y245 w190 h30 vNuevoIntervalo Center c000000, 500
Gui, Font, s9 Bold c191B20, Segoe UI
Gui, Add, Button, x55 y285 w190 h32 gAplicarIntervalo, APLICAR CAMBIOS
Gui, Add, Progress, x20 y335 w260 h2 Background444444 cD5AD72, 100
Gui, Font, s9 Bold cD5AD72, Segoe UI
Gui, Add, Text, x20 y350 w130 h22 Center, F6 - ACTIVAR
Gui, Add, Text, x150 y350 w130 h22 Center, F7 - DETENER
Gui, Font, s8 c666666, Segoe UI
Gui, Add, Text, x20 y390 w260 h20 Center, POE2 z3raInicioCola  |  v1.0.1
Gui, Show, x20 y20 w300 h425, POE2 z3raInicioCola

OnMessage(0x201, "MoverVentana")
SetTimer, ActualizarEstado, 500 ; compruebbo si el juego esta enfocado
return

F6::
IfWinActive, Path of Exile 2
{
    if (scriptActivo)
        return
    scriptActivo := true
    Gosub, ActualizarEstado
    SendInput, {Enter}
    SetTimer, PulsarEnter, %intervalo%
}
return

F7::
scriptActivo := false
SetTimer, PulsarEnter, Off
Gosub, ActualizarEstado
return



PulsarEnter:
if (scriptActivo && WinActive("Path of Exile 2"))
{
    SendInput, {Enter}
}
return


ActualizarEstado:
if (!scriptActivo)
{
    Gui, Font, s22 Bold c888888, Segoe UI
    GuiControl, Font, Estado
    GuiControl,, Estado, ● OFFLINE
    GuiControl,, SubEstado, Script detenido
}
else if (WinActive("Path of Exile 2"))
{
    Gui, Font, s22 Bold c70D69A, Segoe UI
    GuiControl, Font, Estado
    GuiControl,, Estado, ● ONLINE
    GuiControl,, SubEstado, Automatizacion en funcionamiento
}
else
{
    Gui, Font, s22 Bold cD5AD72, Segoe UI
    GuiControl, Font, Estado
    GuiControl,, Estado, ● PAUSADO
    GuiControl,, SubEstado, Esperando al juego...
}
return


AplicarIntervalo:
Gui, Submit, NoHide
if (NuevoIntervalo = "")
{
    MsgBox, 48, Error de configuración, El campo de intervalo está vacío.
    return
}

if (!RegExMatch(NuevoIntervalo, "^\d+$"))
{
    MsgBox, 48, Error de configuración, El intervalo debe ser un número entero. No se permiten letras ni decimales.
    return
}

if (NuevoIntervalo < 500)
{
    MsgBox, 48, Error de configuración, El intervalo debe ser superior a 500 ms.
    return
}
intervalo := NuevoIntervalo
GuiControl,, TextoIntervalo, INTERVALO ACTUAL: %intervalo% ms
if (scriptActivo)
    SetTimer, PulsarEnter, %intervalo%
return




MoverVentana()
{
    PostMessage, 0xA1, 2
}






GuiClose:
scriptActivo := false
SetTimer, PulsarEnter, Off
SetTimer, ActualizarEstado, Off
ExitApp
return

CerrarPrograma:
scriptActivo := false
SetTimer, PulsarEnter, Off
SetTimer, ActualizarEstado, Off
ExitApp
return





; ==========================================
; POE2 Script inicio cola
; Version: 1.0.1
; Developer: Z3RA
; LinkedIn: https://www.linkedin.com/in/adrian-abeijon-carbajo-00609b34b/
; ==========================================
