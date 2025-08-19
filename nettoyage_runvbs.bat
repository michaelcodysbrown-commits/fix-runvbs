@echo off
echo =========================================
echo   Nettoyage des entrées Run.vbs
echo =========================================

:: Supprimer dans le registre utilisateur
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v "Program" /f

:: Supprimer dans le registre machine
reg delete "HKLM\Software\Microsoft\Windows\CurrentVersion\Run" /v "Program" /f

:: Supprimer les fichiers Run.vbs éventuels
del /f /q "%AppData%\Microsoft\Windows\Start Menu\Programs\Startup\Run.vbs"
del /f /q "C:\Users\brown\AppData\Local\Updates\Run.vbs"

echo.
echo Nettoyage terminé. Redémarre ton PC.
pause
