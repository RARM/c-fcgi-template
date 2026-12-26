# C FastCGI Template

This repository contains minimal setup code to run a basic C backend with FastCGI and nginx. It also includes code to run unit tests with GTest easily. It is not difficult to add (e.g., MySQL or PostgreSQL), modify (e.g., Apache instead of nginx), or remove parts of the stack; however, you need to understand the setup.

## Usage

The template uses two Docker containers.
1. The production container compiles and runs the app behind an nginx setup.
2. The developer container provides an environment to easily run tools to package data into the binary or run tests.

### Production

Run this command to build the code and run it in a Docker container.

```shell
docker compose --profile prod up -d --build
```

The setup code will make the app available at http://localhost:8080.

### Development

Most of the code is meant to run on a Unix/macOS system with FastCGI, GTest, and xxd libraries. However, you can use the provided container if you don’t have access to the tools you need.

```shell
docker compose --profile dev up -d --build
```

After launching the container, run this command to enter the container’s environment.

```shell
docker compose --profile dev exec dev sh
```

Here you can...

* compile the binary (useful to check if there are any compiler errors),

```shell
make
```

* run the GTests,

```shell
make test
```

* or compile files in the assets folder to be embedded in the C binary.

```shell
make assets
```
