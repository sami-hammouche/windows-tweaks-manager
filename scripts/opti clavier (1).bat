@echo off
:: Réduit le délai avant répétition des touches
:: La valeur 0 est le délai le plus rapide avant la répétition (200 ms est la valeur minimale autorisée)
reg add "HKEY_CURRENT_USER\Control Panel\Keyboard" /v KeyboardDelay /t REG_SZ /d 0 /f

:: Augmente la vitesse de répétition des touches (1 à 31 ; 31 est la plus rapide)
reg add "HKEY_CURRENT_USER\Control Panel\Keyboard" /v KeyboardSpeed /t REG_SZ /d 31 /f

echo Temps de réaction du clavier réduit avec succès !
pause
