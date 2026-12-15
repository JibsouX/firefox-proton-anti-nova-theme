@echo off
set "GITHUB_URL=https://github.com/JibsouX/firefox-proton-anti-nova-theme"
set "PROJECT_NAME=Firefox Proton Anti-Nova Theme"
:: Theme installer written by BytesEnzo

echo:
echo =============================================================
echo   %PROJECT_NAME% by JibsouX
echo   %GITHUB_URL%
echo =============================================================

set "FIREFOX_DIR=%APPDATA%\Mozilla\Firefox"
if not exist "%FIREFOX_DIR%\profiles.ini" (
    echo Firefox profiles.ini not found at "%FIREFOX_DIR%\profiles.ini"
    exit /b 1
)

set "SUCCESS=0"

echo:
echo WARNING - Installation will replace any existing Firefox custom theme in the selected profile(s).
echo:
echo Installation scope:
echo   A = All Firefox profiles
echo   D = Default Firefox profile
echo   X = Exit without installation
echo:

choice /c ADX /n /m "Select option (A/D/X): "
echo:

if errorlevel 3 (
	echo Installation aborted 
	echo:
	goto :Done
)
if errorlevel 2 goto :DefaultProfile
goto :AllProfiles



:DefaultProfile
:: Find default Firefox profile
set "PROFILE="
for /f "tokens=2 delims==" %%A in (
    'findstr /b "Default=" "%FIREFOX_DIR%\profiles.ini"'
) do if not defined PROFILE set "PROFILE=%%A"

call :InstallProfile "%PROFILE%"
if errorlevel 1 (
	echo Installation failed
) else (
	echo Installation was succcesful
	set "SUCCESS=1"
)
echo:

goto :Done


:AllProfiles
:: Loop thtough all Firefox profiles
for /f "tokens=2 delims==" %%A in (
    'findstr /b "Path=" "%FIREFOX_DIR%\profiles.ini"'
) do (
    call :InstallProfile "%%A"
	if errorlevel 1 (
		echo Installation failed
	) else (
		echo Installation was succcesful
		set "SUCCESS=1"
	)
	echo:
)

goto :Done



:InstallProfile
set "PROFILE=%~1"

:: Normalize profile path
set "PROFILE=%PROFILE:/=\%"
if exist "%FIREFOX_DIR%\%PROFILE%" set "PROFILE=%FIREFOX_DIR%\%PROFILE%"

if not exist "%PROFILE%" (
    echo ERROR - Firefox profile not found at "%PROFILE%"
    exit /b 1
)

echo Profile: %PROFILE%

:: Remove previous version
if exist "%PROFILE%\chrome" rd /s /q "%PROFILE%\chrome"
if errorlevel 1 (
    echo ERROR - Failed to remove previous version at "%PROFILE%\chrome"
    exit /b 1
)

:: Copy theme
md "%PROFILE%\chrome" >nul 2>&1
xcopy /q /s "chrome\*.*" "%PROFILE%\chrome" >nul 2>&1
if errorlevel 1 (
    echo ERROR - Failed to write files to "%PROFILE%\chrome"
    exit /b 1
)

:: Write user preferences
set "USER_JS=%PROFILE%\user.js"
findstr /c:"// %PROJECT_NAME%" "%USER_JS%" >nul 2>&1
if errorlevel 1 (
    (
        echo:
        echo // %PROJECT_NAME%
        echo // %GITHUB_URL%
        echo user_pref^("toolkit.legacyUserProfileCustomizations.stylesheets", true^);
        echo user_pref^("svg.context-properties.content.enabled", true^);
        echo user_pref^("browser.startup.preXulSkeletonUI", false^);
    ) >> "%USER_JS%"

    if errorlevel 1 (
        echo ERROR - Failed to write settings to "%USER_JS%"
        exit /b 1
    )
)

exit /b 0



:Done
if "%SUCCESS%"=="1" (
	echo Restart Firefox to take effect.
	echo:
)
pause
