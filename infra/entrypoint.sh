#!/bin/sh

# Why a separate entry point?
#
# I found it easier to have the start command (along with any other setup
# scripts) in a separate space. It makes it easier to maintain, IMNSHO
# (In My Not So Humble Opinion).

# Start the FastCGI process manager in the background.
# This spawns 2 worker processes of our C application.
spawn-fcgi -p 9000 -n -F 2 /usr/local/bin/app &

# Start Nginx in the foreground
nginx -g 'daemon off;'