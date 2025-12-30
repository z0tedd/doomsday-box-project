WEBUI_ROOT=$DBOX_ROOT/openwebui
echo "Making dirs for open-webui on $WEBUI_ROOT"
mkdir -p $WEBUI_ROOT

sudo nerdctl run -d \
  -p 3000:8080 \
  --gpus all \
  --add-host=host.docker.internal:host-gateway \
  -v "$WEBUI_ROOT:/app/backend/data" \
  --name open-webui \
  --restart always \
  ghcr.io/open-webui/open-webui:git-fe84afd-cuda126
