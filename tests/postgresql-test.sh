
set -euo pipefail

echo "=== PostgreSQL compatibility test ==="

if ! command -v psql >/dev/null; then
  sudo apt update -y
  sudo apt install -y postgresql
fi

sudo systemctl start postgresql
sudo systemctl is-active --quiet postgresql || exit 1

sudo -u postgres psql -c "CREATE USER testuser WITH PASSWORD 'testpass';" || true
sudo -u postgres createdb testdb || true
sudo -u postgres psql -c "GRANT ALL ON DATABASE testdb TO testuser;"

PGPASSWORD=testpass psql -U testuser -d testdb -c "SELECT 1;" || exit 1

psql -U testuser -d testdb -c "CREATE TABLE test(id SERIAL PRIMARY KEY, name TEXT); INSERT INTO test(name) VALUES('ok'); SELECT * FROM test;"

echo "PostgreSQL: OK"