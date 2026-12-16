export COMPOSE_FILE=docker-compose.yml:docker/local/compose.yml COMPOSE_PROFILES=ml
if [[ ${1:-} == live ]]; then
  export COMPOSE_FILE=$COMPOSE_FILE:docker/local/live.yml
fi
