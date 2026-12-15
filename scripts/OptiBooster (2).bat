@echo off
title Optimisation Windows Avancée
color 0A
echo [🧠] Désactivation des rapports d'erreurs & remontées cloud...

:: Désactiver rapports d'erreurs
reg add "HKLM\SOFTWARE\Microsoft\Windows\Windows Error Reporting" /v Disabled /t REG_DWORD /d 1 /f
sc config WerSvc start= disabled

:: Désactiver télémétrie et diagnostics
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v AllowTelemetry /t REG_DWORD /d 0 /f
sc config DiagTrack start= disabled
sc stop DiagTrack

echo [🧹] Nettoyage DNS, NetBIOS, ARP, cache...

:: Flush DNS
ipconfig /flushdns

:: Purge ARP
arp -d *

:: Purge NetBIOS cache
nbtstat -R
nbtstat -RR

:: Purge WMI
winmgmt /verifyrepository
winmgmt /salvagerepository

echo [⚡] Nettoyage du planificateur de tâches...

:: Supprimer tâches inutiles connues (exemples)
schtasks /Change /TN "\Microsoft\Windows\Application Experience\ProgramDataUpdater" /Disable
schtasks /Change /TN "\Microsoft\Windows\Customer Experience Improvement Program\Consolidator" /Disable

echo [🔌] Réduction des services au démarrage...

:: Exemple de services désactivés
sc config XboxGipSvc start= disabled
sc config XblAuthManager start= disabled
sc config XblGameSave start= disabled
sc config WSearch start= disabled
sc config SysMain start= disabled

echo [🧨] Kill processus gourmands...

taskkill /f /im Cortana.exe
taskkill /f /im RuntimeBroker.exe
taskkill /f /im GameBar.exe
taskkill /f /im XboxAppServices.exe

echo [🔒] Désactivation UAC, Bing Search...

:: UAC
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v EnableLUA /t REG_DWORD /d 0 /f

:: Désactiver Bing dans la recherche
reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v BingSearchEnabled /t REG_DWORD /d 0 /f
reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v CortanaConsent /t REG_DWORD /d 0 /f

echo [🧩] Détection CPU (optionnel)...

:: Détection Intel ou AMD
wmic cpu get name > cpuinfo.txt
findstr /i "Intel" cpuinfo.txt >nul
if %errorlevel%==0 (
    echo CPU Intel détecté
    REM :: Tweaks spécifiques Intel ici
) else (
    echo CPU AMD détecté
    REM :: Tweaks spécifiques AMD ici
)
del cpuinfo.txt

echo [🛑] Suppression fonctionnalités Windows inutiles...

:: Exemple de features à désinstaller
dism /Online /Disable-Feature /FeatureName:Internet-Explorer-Optional-amd64 /NoRestart
dism /Online /Disable-Feature /FeatureName:Xps-Viewer /NoRestart
dism /Online /Disable-Feature /FeatureName:Printing-XPSServices-Features /NoRestart

echo.
echo ✅ Optimisation terminée. Redémarrage recommandé.
pause
