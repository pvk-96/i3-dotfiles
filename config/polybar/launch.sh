#!/usr/bin/env bash

# Kill existing polybar instances
pkill polybar

# Small delay to avoid race conditions
sleep 1

# Launch polybar
polybar main &

