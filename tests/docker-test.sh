
set -euo pipefail

echo "=== Docker compatibility test ==="

if ! command -v docker >/dev/null; then
  sudo apt update -y
  sudo apt install -y docker.io
fi

sudo systemctl start docker
sudo systemctl is-active --quiet docker || exit 1

sudo docker run --rm hello-world | grep "Hello from Docker!" || exit 1

sudo docker run -d -p 8080:80 --name test-nginx nginx
sleep 5
curl -s http://localhost:8080 | grep "Welcome to nginx!" || exit 1

sudo docker stop test-nginx >/dev/null
sudo docker rm test-nginx >/dev/null

echo "Docker: OK"