
set -euo pipefail

echo "=== Docker compatibility test on SELECTOS ==="

if ! command -v docker >/dev/null 2>&1; then
  echo "Docker не найден → устанавливаем..."
  sudo apt update -y
  sudo apt install -y docker.io
fi

echo "Запускаем Docker..."
sudo systemctl start docker
if ! sudo systemctl is-active --quiet docker; then
  echo "Ошибка: демон Docker не запустился"
  sudo systemctl status docker --no-pager
  exit 1
fi

echo "Тестируем запуск hello-world..."
sudo docker run --rm hello-world | grep -q "Hello from Docker!" || {
  echo "Ошибка: hello-world не вывел ожидаемый текст"
  exit 1
}

echo "Тестируем запуск nginx на порту 8080..."
sudo docker run -d -p 8080:80 --name test-nginx nginx
sleep 5  

if curl -s -f http://localhost:8080 | grep -q "Welcome to nginx!"; then
  echo "Nginx успешно запущен и отвечает"
else
  echo "Ошибка: nginx не отвечает или не содержит 'Welcome to nginx!'"
  sudo docker logs test-nginx
  exit 1
fi

sudo docker stop test-nginx >/dev/null
sudo docker rm test-nginx >/dev/null

echo "Docker: Все проверки пройдены успешно ✓"