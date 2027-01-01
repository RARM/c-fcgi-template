# C FastCGI Template

This repository contains minimal setup code to run a basic C backend with FastCGI and nginx, and it includes code to run unit tests with GTest. It is not difficult to add (e.g., MySQL or PostgreSQL), modify (e.g., Apache instead of nginx), or remove parts of the stack; however, you need to understand the setup.

Use the [Quick Usage Guide](#quick-usage-guide) as a reference on what commands to run for building or testing the app.

Read through the [Understand the Setup](#understand-the-setup) to get a more detailed view of how everything is organized.

I hope this setup allows you to explore some exciting web problems in C! :D

## Quick Usage Guide

The template uses two Docker containers.
1. The production container compiles and runs the app behind an nginx setup.
2. The developer container provides an environment for development.

### Docker Production Mode

Run this command to build the code and run it in a Docker container.

```shell
docker compose --profile prod up -d --build
```

The setup code will make the app available at http://localhost:8080.

> [!WARNING]
> Production here does not mean publishing it on a server for public access. That may require other checks and compiling your program to your specific needs.
>
> This production mode lets you run your C backend with minimal effort, regardless of your development platform.

### Docker Development Mode

Most of the code is meant to run on a Unix/macOS system with FastCGI, GTest, and xxd. However, you can use the provided container if you don’t have access to the tools you need.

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

## Understand the Setup

The [Quick Usage Guide](#quick-usage-guide) is meant to get you up to speed or serve as a reference. However, you may want to change things if you are going to use this repository for a project. This section briefly discusses those other parts you may want to pay attention to.

### Compilation & Assets

The Makefile contains four commands and two compiler configurations.

Commands:

1. `make build` (default, also `make`): This will compile the code for production. It uses the C99 standard and the `-O2` optimization flag. You can adjust these at the top of the [Makefile](./Makefile).

2. `make test`: This command will use the second compiler configuration. It uses C++17 (minimum required for GTest) to compile unit tests in the `/test` directory. It will run the tests automatically.

3. `make assets`: There are times when you may want to include certain binaries or text files directly into the main app’s binary. If that is the case, you drop those files in the `/assets` folder and run `make assets`. That will create header files in the `/src/assets` folder, which you can include with `#include` in your code.

4. `make clean-assets`: You may not need this, but it is available to delete all the assets in `/src/assets` in case you want to rebuild them with `make assets`.

5. `make clean`: Deletes everything in the `/build` directory.

### Intrastructure

There are at least three pieces to look at regarding infrastructure.
1. Docker
2. Startup script
3. Server configuration

#### Docker

The template has two Docker instructions:

- `Dockerfile`: These instructions build the app and serve it in a separate slim image.

- `Dockerfile.dev`: These instructions build an environment to develop the app. The image lets you run `make` commands, compile assets, run tests, and see any compilation errors.

Both files have a `sudo apt install` instruction to install dependencies. The dependencies vary based on the image’s purpose; a builder image will have more than the image running the app, as it needs the compiler and dev libraries, for example.

However, you don’t have to interact with these files directly. The Docker Compose file uses them for the `dev` and `prod` profiles, which allow you to use the commands in the [Quick Usage Guide](#quick-usage-guide).

#### Startup Script

Once the app is compiled, the template runs it with `spawn-fcgi`. To make the initialization commands easy to edit, they were placed in `/infra/entrypoint.sh`.

This could allow you, for example, to run instructions to migrate databases.

#### Server Configuration

The Docker image running the app uses nginx as the web server. This will show you how to configure your C backend with a separate web server (instead of using libhttp or a built-in server). You can find the example configuration file in `/infra/nginx.conf`. It should be easy to rewrite for Apache2 if needed.

#### Edit Accordingly

Remember, this is a template. It is meant to help you get started with a working C backend, so edit the Docker images, startup script, and server configuration to fit your needs. I don’t see any reason this setup couldn’t use Apache, a MySQL library, or anything else.

## No AI Policy & Contributions

LLMs are not allowed in any form in this repository. Please do not create issues or pull requests containing AI; use your English even if it is not that good.

Contributions are welcome, but I will work on adding more documentation for that later.

# License

See [LICENSE](./LICENSE).
