SEARXNG_ROOT=$DBOX_ROOT
echo "Making dirs for searxng on $SEARXNG_ROOT"
SEARXNG_FOLDER=$SEARXNG_ROOT/searxng
mkdir -p $SEARXNG_FOLDER/config/ $SEARXNG_FOLDER/data/
echo "Created folders"

echo "Running the containers"
# Run the container
sudo nerdctl run --name searxng -d \
  --restart "always" \
  -p 8888:8080 \
  -v "$SEARXNG_FOLDER/config/:/etc/searxng/" \
  -v "$SEARXNG_FOLDER/data/:/var/cache/searxng/" \
  docker.io/searxng/searxng:2025.12.30-a5c946a32
