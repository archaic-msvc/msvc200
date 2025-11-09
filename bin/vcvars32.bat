@echo off
rem
rem Root of Visual C++ installed files.
rem     Note: This batch file will not work on Windows NT if MSDevDir contains spaces.
rem
rem set MSDevDir=C:\MSDEV
set MSDevDir=%~dp0\..

rem
rem VcOsDir is used to help create either a Windows 95 or Windows NT specific path.
rem
set VcOsDir=WIN95
if "%OS%" == "Windows_NT" set VcOsDir=WINNT

if "%1" == "x86" goto x86

echo Usage: vcvars32 [target]
echo     Where target is one of the following: x86.
if "%1" == "" goto default
goto done

:default
echo No target specified.  Selecting x86 as default target. 

:x86
rem
echo Setting environment for building x86 target
if "%OS%" == "Windows_NT" set PATH=%MSDevDir%\bin;%MSDevDir%\bin\%VcOsDir%;%PATH%
if "%OS%" == "" set PATH="%MSDevDir%\bin";"%MSDevDir%\bin\%VcOsDir%";"%PATH%"
set INCLUDE=%MSDevDir%\include;%MSDevDir%\mfc\include;%INCLUDE%
set LIB=%MSDevDir%\lib;%MSDevDir%\mfc\lib;%LIB%
goto done

:done
set VcOsDir=
