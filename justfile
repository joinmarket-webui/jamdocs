# This justfile requires https://github.com/casey/just

# Load environment variables from `.env` file.
set dotenv-load
# Fail the script if the env file is not found.
set dotenv-required

project_dir := justfile_directory()

venv_dir := project_dir / '.venv'
venv_bin := venv_dir / 'bin'

# print available targets
[group("project-agnostic")]
default:
    @just --list --justfile {{justfile()}}

# evaluate and print all just variables
[group("project-agnostic")]
evaluate:
    @just --evaluate

# print system information such as OS and architecture
[group("project-agnostic")]
system-info:
    @echo "architecture: {{arch()}}"
    @echo "os: {{os()}}"
    @echo "os family: {{os_family()}}"

# create a local python virtualenv (if missing)
[group("mkdocs")]
venv:
    @test -x {{venv_bin}}/python || python3 -m venv {{venv_dir}}

# install mkdocs and dependencies into the local virtualenv
[group("mkdocs")]
install: venv
    {{venv_bin}}/pip install mkdocs mkdocs-material

# update mkdocs and dependencies in the local virtualenv
[group("mkdocs")]
update: venv
    {{venv_bin}}/pip install -U mkdocs mkdocs-material

# serve the docs locally with live reload
[group("mkdocs")]
serve:
    {{venv_bin}}/mkdocs serve

# build the static site into ./site
[group("mkdocs")]
build:
    {{venv_bin}}/mkdocs build

# build the docs in strict mode (fail on warnings)
[group("mkdocs")]
check:
    {{venv_bin}}/mkdocs build --strict
