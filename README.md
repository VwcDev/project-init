# project-init

Start a new project in one command: folder, git, README, .gitignore, .editorconfig, .env.example, first commit.

Creates a ready-to-go project folder: git repo, README, a proper .gitignore for the stack, .editorconfig, .env.example and a starter file, then makes the first commit.

## Usage

```
project-init my-api node
project-init scraper python D:\code
project-init landing web
project-init my-resource lua
```

## Notes

- Stacks: `node` (package.json + src/index.js), `python` (main.py + requirements.txt), `web` (index.html/style.css/main.js), `lua` (main.lua).
- Needs git in PATH. Uses your normal git name and email for the first commit.

## Install

Download `project-init.cmd` (or clone the repo) and run it from a terminal. Put it in a folder that is on your PATH to call it from anywhere. Windows 10 and 11, nothing else to install.

---

Part of a set of small Windows tools. More on [my profile](https://github.com/VwcDev). MIT licensed.
