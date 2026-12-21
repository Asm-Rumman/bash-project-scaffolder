# Bash Project Scaffolder

A small shell script that creates a clean starter folder for a new Python, Node.js or plain web project, so you do not repeat the same setup by hand.

## Features
- Three project types: python (src/ and tests/), node (package.json and src/), web (index.html, style.css, script.js)
- Every project gets a README.md and a matching .gitignore
- Validates the project name and refuses to overwrite an existing folder
- Includes test.sh, a plain Bash test script with 12 checks

## How to run
~~~
chmod +x scaffold.sh test.sh
./scaffold.sh python my_tool
./scaffold.sh node my-app ~/projects
./scaffold.sh web portfolio-test
~~~

Example output:

~~~
Created node project at ./my-app:
  .gitignore
  README.md
  package.json
  src/index.js
~~~

## Run the tests
~~~
./test.sh
~~~

Expected last line: 12 passed, 0 failed

## Notes
Written for Bash 4 or newer on Linux and macOS (tested on Ubuntu with Bash 5.2). The generated files are deliberately minimal starting points.
