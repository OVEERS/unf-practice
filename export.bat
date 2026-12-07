@echo off
chcp 65001 >nul

rem
set V8="D:\Windows\Program Files (x86)\1С\8.3.27.1786\bin\1cv8.exe"
set BASE=D:\Windows\1C\GitHub1C
set IBUSER=Абдулов (директор)
set IBPWD=
set REPO=D:\Windows\1C\GitHubPR
set REPOUSER=admin
set REPOPWD=123
set EXT=ПР_Расширение
set PRJ=C:\git\unf-practice
set MSG=Модуль А: инфраструктура разработки, выгрузка из хранилища

echo === 1. Обновление из хранилища ===
start /wait "" %V8% DESIGNER /F "%BASE%" /DisableStartupDialogs /N "%IBUSER%" /P "%IBPWD%" /ConfigurationRepositoryF "%REPO%" /ConfigurationRepositoryN %REPOUSER% /ConfigurationRepositoryP %REPOPWD% /ConfigurationRepositoryUpdateCfg -Extension %EXT% -force /Out "%TEMP%\log1.txt"
type "%TEMP%\log1.txt"

echo === 2. Выгрузка cfe ===
start /wait "" %V8% DESIGNER /F "%BASE%" /DisableStartupDialogs /N "%IBUSER%" /P "%IBPWD%" /DumpCfg "%PRJ%\unf-practice.cfe" -Extension %EXT% /Out "%TEMP%\log2.txt"
type "%TEMP%\log2.txt"

echo === 3. Выгрузка исходников ===
if not exist "%PRJ%\src" mkdir "%PRJ%\src"
start /wait "" %V8% DESIGNER /F "%BASE%" /DisableStartupDialogs /N "%IBUSER%" /P "%IBPWD%" /DumpConfigToFiles "%PRJ%\src" -Extension %EXT% /Out "%TEMP%\log3.txt"
type "%TEMP%\log3.txt"

echo === 4. GitLab ===
cd /d "%PRJ%"
git add .
git commit -m "%MSG%"
git push

echo.
pause