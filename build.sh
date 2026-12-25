for a in claude codex; do
  docker build --pull -f Dockerfile.$a -t $a-tools:v1 .
  docker image save $a-tools:v1 -o $a-tools.tar
  sbx template load $a-tools.tar
done
