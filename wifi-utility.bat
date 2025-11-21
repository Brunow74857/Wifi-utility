@echo off
setlocal enabledelayedexpansion
cls
title wifi-utility -By Bruninszz
color 1f

:banner
cls
echo(                                        _  __ _             _   _ _ _ _         
echo(                              __      _(_)/ _(_)      _   _^| ^|_(_) (_) ^|_ _   _ 
echo(                              \ \ /\ / / ^| ^|_^| ^|_____^| ^| ^| ^| __^| ^| ^| ^| __^| ^| ^| ^|
echo(                               \ V  V /^| ^|  _^| ^|_____^| ^|_^| ^| ^|_^| ^| ^| ^| ^|_^| ^|_^| ^|
echo(                                \_/\_/ ^|_^|_^| ^|_^|      \__,_^|\__^|_^|_^|_^\__^\__, ^|
echo(                                                                          ^|___/

echo --------------------------------------------
echo 1) Verificar ping
echo 2) Verificar redes salvas
echo 3) Ver senha de uma rede salva
echo 4) Sair
echo ---------------------------------------------
set /p escolha=Digite:

if "%escolha%" == "1" (
    cls
    echo Testando ping...
    ping 8.8.8.8 | find "dia"
    echo.
    pause
)

if "%escolha%" == "2" (
    cls
    netsh wlan show profiles | find ":"
    echo.
    pause
)

if "%escolha%" == "3" (
    cls
    set /p redewifi=Digite o nome de uma rede wifi salva:
    echo.
    netsh wlan show profile "!redewifi!" key=CLEAR | find "da Chave"
    echo.
    pause
)

if "%escolha%" == "4" (
    exit
)

goto banner

pause > nul 