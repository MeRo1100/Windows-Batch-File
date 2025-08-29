@echo off 
echo.
:menu
echo enter your choice:
    echo [1] Open notepad and calculator simultaneously 
    echo [2] Disk cleanup
    echo [3] Creation of user accounts by reading users names from a file
    echo [4] List all the temporary files
    echo [5] moving file
    set /p option=
    if %option%== 1 goto display[1]
    if %option%== 2 goto display[2]
    if %option%== 3 goto display[3]
    if %option%== 4 goto display[4]
    if %option%== 5 goto display[5]
echo.
:display[1]
echo.


echo [1] Been Entered
start c:\windows\system32\calc.exe"

start c:\windows\system32\notepad.exe"

pause
goto menu

echo.  

pause
goto menu
echo.
:display[2]
echo.
echo [2] Been Entered
start %windir%\system32\cleanmgr.exe
pause

goto menu
 
echo.
goto display [3]
echo.
echo [3] Been Entered
:display[3]
for /f "tokens=*" %%A in (G:\MayarOS\MayarAccount.txt) do (NET USER %%A  /ADD)
echo.
echo function finish
pause 
goto menu
echo.
goto display [4]
echo.
echo [4] been Entered
:display [4]
rem For each file in your folder
for %%a in (".\*") do (
rem check if the file has an extension and if it is not our script
if "%%~xa" NEQ ""  if "%%~dpxa" NEQ "%~dpx0" (
rem check if extension folder exists, if not it is created
if not exist "%%~xa" mkdir "%%~xa"
rem Move the file to directory
move "%%a" "%%~dpa%%~xa\"
))
echo.
pause
goto menu
 
echo.
:display[5]
echo [5] Been Entered
MOVE G:\Assignment\mayarr.txt G:\MayarOS
echo.
pause
