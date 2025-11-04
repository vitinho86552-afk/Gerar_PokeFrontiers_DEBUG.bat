@echo off
setlocal EnableExtensions EnableDelayedExpansion
title Gerador do Modpack - DEBUG MODE (NAO FECHA SOZINHO)

echo ============================================================
echo  Pokefrontiers - Pixelmon Adventure (Forge 1.20.1)
echo  INSTALADOR DEBUG - SEM MODS (.jar)
echo ============================================================
echo.

rem === Caminho fixo confirmado pelo usuario ===
set "TARGET=C:\Users\Vitor\AppData\Roaming\.minecraft"

echo Usando pasta .minecraft em:
echo   "%TARGET%"
echo.

if not exist "%TARGET%" (
    echo ERRO: A pasta nao existe!
    echo Verifique o caminho e tente novamente.
    pause
    exit /b
)

echo Criando estrutura de pastas...
mkdir "%TARGET%\config" 2>nul
mkdir "%TARGET%\kubejs\startup_scripts" 2>nul
mkdir "%TARGET%\kubejs\server_scripts" 2>nul
mkdir "%TARGET%\kubejs\client_scripts" 2>nul
mkdir "%TARGET%\kubejs\assets\pokefrontiers\lang" 2>nul
mkdir "%TARGET%\world\datapacks\pokefrontiers\data\pokefrontiers\functions" 2>nul
mkdir "%TARGET%\resourcepacks" 2>nul
mkdir "%TARGET%\shaderpacks" 2>nul
mkdir "%TARGET%\tools" 2>nul

echo OK.
echo.

echo Criando arquivos do modpack...

rem === README ===
> "%TARGET%\README_Pokefrontiers.txt" (
echo Pokefrontiers - Pixelmon Adventure (Forge 1.20.1)
echo Este pacote inclui scripts, configs, datapacks, etc. NAO inclui os mods .jar.
echo.
echo Para gerar a HUB no mundo, use o comando:
echo    /function pokefrontiers:hub
)

rem === LANG JSON ===
> "%TARGET%\kubejs\assets\pokefrontiers\lang\pt_br.json" (
echo {
echo   "item.kubejs.region_compass": "Bussola Regional",
echo   "item.kubejs.mystic_key": "Chave Mistica",
echo   "item.kubejs.raid_key": "Chave de Raid",
echo   "item.kubejs.legendary_radar": "Radar de Lendario"
echo }
)

rem === STARTUP SCRIPT ===
> "%TARGET%\kubejs\startup_scripts\pokefrontiers_startup.js" (
echo console.info("KubeJS Startup script carregado");
)

rem === SERVER SCRIPT ===
> "%TARGET%\kubejs\server_scripts\pokefrontiers_server.js" (
echo console.info("KubeJS Server script carregado");
)

rem === DATAPACK FILES ===
> "%TARGET%\world\datapacks\pokefrontiers\pack.mcmeta" (
echo { "pack": { "pack_format": 26, "description": "Pokefrontiers datapack" } }
)

> "%TARGET%\world\datapacks\pokefrontiers\data\pokefrontiers\functions\hub.mcfunction" (
echo tellraw @a {"text":"[Pokefrontiers] HUB GERADA","color":"green"}
)

echo Finalizando instalacao...
echo.

echo ✅ INSTALADO COM SUCESSO!
echo Agora abra o Minecraft (Forge 1.20.1), crie um mundo e digite:
echo     /function pokefrontiers:hub
echo.
pause
exit /b
