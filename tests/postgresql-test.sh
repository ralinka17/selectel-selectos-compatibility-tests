
set -euo pipefail

echo "=== PostgreSQL compatibility test on SELECTOS ==="

if ! command -v psql >/dev/null 2>&1; then
  echo "PostgreSQL не найден → устанавливаем..."
  sudo apt update -y
  sudo apt install -y postgresql
fi

echo "Запускаем PostgreSQL..."
sudo systemctl start postgresql
if ! sudo systemctl is-active --quiet postgresql; then
  echo "Ошибка: служба PostgreSQL не запустилась"
  sudo systemctl status postgresql --no-pager
  exit 1
fi

sudo -u postgres psql -c "CREATE USER testuser WITH PASSWORD 'testpass';" || true
sudo -u postgres createdb testdb || true
sudo -u postgres psql -c "GRANT ALL PRIVILEGES ON DATABASE testdb TO testuser;" || true

echo "Проверяем подключение и базовую операцию..."
PGPASSWORD=testpass psql -U testuser -d testdb -c "SELECT 1;" || {
  echo "Ошибка подключения к базе"
  exit 1
}

psql -U testuser -d testdb -c "
  CREATE TABLE IF NOT EXISTS test_table (id SERIAL PRIMARY KEY, name TEXT);
  INSERT INTO test_table (name) VALUES ('Test OK');
  SELECT * FROM test_table;
" || {
  echo "Ошибка при работе с таблицей"
  exit 1
}

echo "PostgreSQL: Все проверки пройдены успешно ✓"