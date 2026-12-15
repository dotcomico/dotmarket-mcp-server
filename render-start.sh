#!/bin/sh
# Start command for the Render live demo (see render.yaml in dotmarket-server).
# Free Render services can't use the private network, so the backend is reached
# through its public URL, built from the host name Render passes in BACKEND_HOST.
if [ -n "$BACKEND_HOST" ]; then
  export BACKEND_API_URL="https://${BACKEND_HOST}.onrender.com"
fi
exec python -m src.server
