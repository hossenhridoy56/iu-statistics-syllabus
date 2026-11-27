@echo off
echo ===================================================
echo   Pushing Statistics Syllabus to GitHub
echo ===================================================
echo.
set /p REPO_NAME=Enter your GitHub repository name [default: iu-statistics-syllabus]: 
if "%REPO_NAME%"=="" set REPO_NAME=iu-statistics-syllabus

"C:\Users\LAPTOP BD\AppData\Local\Programs\MinGit\cmd\git.exe" remote remove origin 2>nul
"C:\Users\LAPTOP BD\AppData\Local\Programs\MinGit\cmd\git.exe" remote add origin https://github.com/hossenhridoy56/%REPO_NAME%.git
"C:\Users\LAPTOP BD\AppData\Local\Programs\MinGit\cmd\git.exe" branch -M main

echo.
echo Pushing to https://github.com/hossenhridoy56/%REPO_NAME%.git ...
echo (If prompted, sign in via your browser or enter your GitHub Personal Access Token)
echo.

"C:\Users\LAPTOP BD\AppData\Local\Programs\MinGit\cmd\git.exe" push -u origin main

echo.
echo Done! Press any key to exit.
pause >nul
