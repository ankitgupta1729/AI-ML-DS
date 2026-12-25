#!/bin/sh
# Starts Next.js, and stops it as soon as Convex stops. Without this, closing
# the terminal leaves Next.js running, and the next `npm run dev` fails with
# "Another next dev server is already running".
next dev &
next_pid=$!
trap 'kill $next_pid 2>/dev/null; exit' INT TERM

# $PPID is the Convex process that started this script.
while kill -0 $PPID 2>/dev/null && kill -0 $next_pid 2>/dev/null; do
  sleep 1
done
kill $next_pid 2>/dev/null
