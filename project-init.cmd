@echo off
setlocal EnableExtensions

:: project-init.cmd <name> [node|python|web|lua] [folder]
:: New project in one command: folder, git repo, README, a proper
:: .gitignore for the stack, .editorconfig, .env.example and a
:: starter file. Makes the first commit for you.
::
::   project-init my-api node
::   project-init scraper python D:\code

set "NAME=%~1"
set "KIND=%~2"
set "BASE=%~3"
if "%NAME%"=="" goto usage
if "%KIND%"=="" set "KIND=node"
if "%BASE%"=="" set "BASE=%CD%"
for %%k in (node python web lua) do if /i "%KIND%"=="%%k" set "OK=1"
if not defined OK goto usage

set "P=%BASE%\%NAME%"
if exist "%P%" (
    echo "%P%" already exists
    exit /b 1
)
mkdir "%P%" || exit /b 1
pushd "%P%"

:: ---- common files
> README.md (
    echo # %NAME%
    echo.
    echo Short description of what this does.
    echo.
    echo ## Setup
    echo.
)
> .editorconfig (
    echo root = true
    echo.
    echo [*]
    echo indent_style = space
    echo indent_size = 4
    echo end_of_line = lf
    echo charset = utf-8
    echo trim_trailing_whitespace = true
    echo insert_final_newline = true
    echo.
    echo [*.{js,ts,json,yml,yaml,html,css}]
    echo indent_size = 2
    echo.
    echo [*.{bat,cmd}]
    echo end_of_line = crlf
)
> .env.example echo # copy to .env and fill in - .env is git-ignored
> .gitignore (
    echo .env
    echo .env.*
    echo !.env.example
    echo .vscode/
    echo .idea/
    echo *.log
    echo Thumbs.db
    echo .DS_Store
)

if /i "%KIND%"=="node" (
    >> .gitignore echo node_modules/
    >> .gitignore echo dist/
    >> .gitignore echo coverage/
    >> README.md echo     npm install
    >> README.md echo     npm start
    mkdir src
    > src\index.js echo console.log^('%NAME% running'^);
    > package.json (
        echo {
        echo   "name": "%NAME%",
        echo   "version": "0.1.0",
        echo   "private": true,
        echo   "main": "src/index.js",
        echo   "scripts": {
        echo     "start": "node src/index.js",
        echo     "dev": "node --watch src/index.js"
        echo   }
        echo }
    )
)
if /i "%KIND%"=="python" (
    >> .gitignore echo __pycache__/
    >> .gitignore echo *.pyc
    >> .gitignore echo .venv/
    >> .gitignore echo venv/
    >> README.md echo     python -m venv .venv
    >> README.md echo     .venv\Scripts\activate
    >> README.md echo     pip install -r requirements.txt
    >> README.md echo     python main.py
    type nul > requirements.txt
    > main.py (
        echo def main^(^):
        echo     print^("%NAME% running"^)
        echo.
        echo.
        echo if __name__ == "__main__":
        echo     main^(^)
    )
)
if /i "%KIND%"=="web" (
    >> .gitignore echo node_modules/
    >> .gitignore echo dist/
    >> README.md echo     open index.html
    > index.html (
        echo ^<!doctype html^>
        echo ^<html lang="en"^>
        echo ^<head^>
        echo   ^<meta charset="utf-8"^>
        echo   ^<meta name="viewport" content="width=device-width, initial-scale=1"^>
        echo   ^<title^>%NAME%^</title^>
        echo   ^<link rel="stylesheet" href="style.css"^>
        echo ^</head^>
        echo ^<body^>
        echo   ^<h1^>%NAME%^</h1^>
        echo   ^<script src="main.js"^>^</script^>
        echo ^</body^>
        echo ^</html^>
    )
    > style.css echo body { font-family: system-ui, sans-serif; margin: 2rem; }
    > main.js echo console.log^('%NAME%'^);
)
if /i "%KIND%"=="lua" (
    >> README.md echo     lua main.lua
    > main.lua echo print^("%NAME% running"^)
)

where git >nul 2>&1 && (
    git init -q
    git add -A
    git commit -q -m "initial commit" >nul 2>&1
)
popd

echo created %P%  ^(%KIND%^)
exit /b 0

:usage
echo usage: %~n0 ^<name^> [node^|python^|web^|lua] [folder]
exit /b 1
