@echo off
setlocal enabledelayedexpansion
chcp 65001 > nul

:: =============================================================================
:: FFmpeg User-Friendly Tool v1.0
:: Features: Compress, Extract Audio, Slice Video, Create GIF
:: =============================================================================


if not exist "ffmpeg\ffmpeg.exe" (
    cls
    echo.
    echo  ERROR: 'ffmpeg\ffmpeg.exe' not found!
    echo.
    echo  Please create a folder named 'ffmpeg' and place ffmpeg.exe inside it.
    echo.
    pause
    exit
)

:mainMenu
cls
echo.
echo                                          ===================================
echo                                              FFmpeg User-Friendly Tool
echo                                          ===================================
::Brain ROT
echo.
echo ⠄⠄⠄⢰⣧⣼⣯⠄⣸⣠⣶⣶⣦⣾⠄⠄⠄⠄⡀⠄⢀⣿⣿⠄⠄⠄⢸⡇⠄⠄
echo ⠄⠄⠄⣾⣿⠿⠿⠶⠿⢿⣿⣿⣿⣿⣦⣤⣄⢀⡅⢠⣾⣛⡉⠄⠄⠄⠸⢀⣿⠄
echo ⠄⠄⢀⡋⣡⣴⣶⣶⡀⠄⠄⠙⢿⣿⣿⣿⣿⣿⣴⣿⣿⣿⢃⣤⣄⣀⣥⣿⣿⠄
echo ⠄⠄⢸⣇⠻⣿⣿⣿⣧⣀⢀⣠⡌⢻⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⠿⠿⣿⣿⣿⠄
echo ⠄⢀⢸⣿⣷⣤⣤⣤⣬⣙⣛⢿⣿⣿⣿⣿⣿⣿⡿⣿⣿⡍⠄⠄⢀⣤⣄⠉⠋⣰
echo ⠄⣼⣖⣿⣿⣿⣿⣿⣿⣿⣿⣿⢿⣿⣿⣿⣿⣿⢇⣿⣿⡷⠶⠶⢿⣿⣿⠇⢀⣤
echo ⠘⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣽⣿⣿⣿⡇⣿⣿⣿⣿⣿⣿⣷⣶⣥⣴⣿⡗
echo ⢀⠈⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⠄
echo ⢸⣿⣦⣌⣛⣻⣿⣿⣧⠙⠛⠛⡭⠅⠒⠦⠭⣭⡻⣿⣿⣿⣿⣿⣿⣿⣿⡿⠃⠄
echo ⠘⣿⣿⣿⣿⣿⣿⣿⣿⡆⠄⠄⠄⠄⠄⠄⠄⠄⠹⠈⢋⣽⣿⣿⣿⣿⣵⣾⠃⠄
echo ⠄⠘⣿⣿⣿⣿⣿⣿⣿⣿⠄⣴⣿⣶⣄⠄⣴⣶⠄⢀⣾⣿⣿⣿⣿⣿⣿⠃⠄⠄
echo ⠄⠄⠈⠻⣿⣿⣿⣿⣿⣿⡄⢻⣿⣿⣿⠄⣿⣿⡀⣾⣿⣿⣿⣿⣛⠛⠁⠄⠄⠄
echo ⠄⠄⠄⠄⠈⠛⢿⣿⣿⣿⠁⠞⢿⣿⣿⡄⢿⣿⡇⣸⣿⣿⠿⠛⠁⠄⠄⠄⠄⠄
echo ⠄⠄⠄⠄⠄⠄⠄⠉⠻⣿⣿⣦⡙⠻⣷⣾⣿⠃⠿⠋⠁⠄⠄⠄⠄⠄⢀⣠⣴
echo ⣿⣿⣿⣶⣶⣮⣥⣒⠲⢮⣝⡿⣿⣿⡆⣿⡿⠃⠄⠄⠄⠄⠄⠄⠄⣠⣴⣿⣿⣿
echo.
echo Made by Kuro 4 ALL of You lazy ass ppl "medo"
echo  Please choose an option:
echo.
echo    1. Compress Videos
echo    2. Extract Audio to MP3
echo    3. Slice a Video
echo    4. Create a GIF from Video
echo    5. Exit
echo.

choice /c 12345 /n /m "Enter your choice: "
if errorlevel 5 goto :eof
if errorlevel 4 goto createGif
if errorlevel 3 goto sliceVideo
if errorlevel 2 goto extractAudio
if errorlevel 1 goto compressMenu
goto mainMenu

::==============================================================================
:: OPTION 1: COMPRESSION MENU
::==============================================================================

:compressMenu
cls
echo ===================================
echo     Video Compression Menu
echo ===================================
echo.
echo  How do you want to select videos?
echo.
echo    1. Compress ALL videos in this folder
echo    2. Compress only the FIRST video
echo    3. Select a RANGE of videos
echo    4. Back to Main Menu
echo.

choice /c 1234 /n /m "Enter your choice: "
if errorlevel 4 goto mainMenu
if errorlevel 3 goto compressRange
if errorlevel 2 goto compressFirst
if errorlevel 1 goto compressAll
goto compressMenu

:compressAll
cls
echo ===================================
echo  Compressing ALL Videos...
echo ===================================
echo.
set "videosFound=0"
for %%F in (*.mp4 *.mkv *.avi *.mov *.webm) do (
    set "videosFound=1"
    echo Processing: "%%F"
    ffmpeg\ffmpeg.exe -i "%%F" -vcodec libx264 -crf 23 -preset medium "%%~nF_compressed.mp4"
    echo.
)
if "%videosFound%"=="0" (echo No video files found.) else (echo All tasks completed!)
echo. & pause & goto mainMenu

:compressFirst
cls
echo ===================================
echo  Compressing FIRST Video...
echo ===================================
echo.
set "firstFile="
for %%F in (*.mp4 *.mkv *.avi *.mov *.webm) do (set "firstFile=%%F" & goto :foundFirst)
echo No video files found. & echo. & pause & goto mainMenu
:foundFirst
echo Processing: "%firstFile%"
for %%A in ("%firstFile%") do (
    ffmpeg\ffmpeg.exe -i "%%A" -vcodec libx264 -crf 23 -preset medium "%%~nA_compressed.mp4"
)
echo. & echo Task completed! & echo. & pause & goto mainMenu

:compressRange
cls
echo ===================================
echo   Select Range of Videos
echo ===================================
echo.
set count=0
for %%F in (*.mp4 *.mkv *.avi *.mov *.webm) do (
    set /a count+=1 & set "file[!count!]=%%F" & echo !count!. %%F
)
if %count%==0 (echo No video files found. & echo. & pause & goto mainMenu)
echo. & set /p range="Enter a range (e.g., 1-5) or a single number (e.g., 3): "
for /f "tokens=1,2 delims=-" %%a in ("%range%") do (set startNum=%%a & if "%%b"=="" (set endNum=%%a) else (set endNum=%%b))
echo. & echo Starting compression... & echo.
for /l %%i in (%startNum%, 1, %endNum%) do (
    if defined file[%%i] (
        for %%N in ("!file[%%i]!") do (
            echo Processing #%%i: "%%N"
            ffmpeg\ffmpeg.exe -i "%%N" -vcodec libx264 -crf 23 -preset medium "%%~nN_compressed.mp4" & echo.
        )
    )
)
echo Range processing complete! & echo. & pause & goto mainMenu

::==============================================================================
:: OPTION 2: EXTRACT AUDIO TO MP3
::==============================================================================
:extractAudio
call :selectSingleFile "Extract Audio"
if not defined selectedFile goto mainMenu

for %%F in ("%selectedFile%") do (
    echo.
    echo Extracting audio from "%%F"...
    ffmpeg\ffmpeg.exe -i "%%F" -vn -b:a 192k "%%~nF.mp3"
    echo.
    echo Audio saved as "%%~nF.mp3"
)
echo. & pause & goto mainMenu

::==============================================================================
:: OPTION 3: SLICE VIDEO
::==============================================================================
:sliceVideo
call :selectSingleFile "Slice Video"
if not defined selectedFile goto mainMenu
echo.
echo Please use HH:MM:SS format (e.g., 00:01:23).
echo.
set /p startTime="Enter start time: "
set /p endTime="Enter end time: "
echo.
for %%F in ("%selectedFile%") do (
    echo Slicing video...
    ffmpeg\ffmpeg.exe -i "%%F" -ss %startTime% -to %endTime% -c copy "%%~nF_sliced.mp4"
    echo.
    echo Video saved as "%%~nF_sliced.mp4"
)
echo. & pause & goto mainMenu

::==============================================================================
:: OPTION 4: CREATE GIF
::==============================================================================
:createGif
call :selectSingleFile "Create GIF"
if not defined selectedFile goto mainMenu
echo.
echo Please use HH:MM:SS format for start time.
echo.
set /p startTime="Enter start time (e.g., 00:00:10): "
set /p duration="Enter duration in seconds (e.g., 3): "
echo.
echo This is a two-step process, please wait...
echo.
for %%F in ("%selectedFile%") do (
    echo Step 1: Generating color palette...
    ffmpeg\ffmpeg.exe -y -i "%%F" -ss %startTime% -t %duration% -vf "fps=15,scale=500:-1:flags=lanczos,palettegen" palette.png
    
    echo Step 2: Creating GIF using palette...
    ffmpeg\ffmpeg.exe -i "%%F" -i palette.png -ss %startTime% -t %duration% -filter_complex "fps=15,scale=500:-1:flags=lanczos[x];[x][1:v]paletteuse" "%%~nF.gif"
    
    echo.
    echo GIF saved as "%%~nF.gif"
)
if exist palette.png del palette.png
echo. & pause & goto mainMenu

::==============================================================================
:: SUBROUTINE: Select a single file from a list
::==============================================================================
:selectSingleFile
cls
echo ===================================
echo   %~1
echo ===================================
echo.
echo Please select a video file:
echo.
set count=0
for %%F in (*.mp4 *.mkv *.avi *.mov *.webm) do (
    set /a count+=1
    set "file[!count!]=%%F"
    echo !count!. %%F
)
if %count%==0 (
    echo No video files found.
    echo.
    pause
    set "selectedFile="
    goto :eof
)
echo.
set /p fileNum="Enter the number of the video: "
if not defined file[%fileNum%] (
    echo Invalid selection.
    pause
    set "selectedFile="
    goto :eof
)
set "selectedFile=!file[%fileNum%]!"
goto :eof