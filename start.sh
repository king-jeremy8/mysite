#!/data/data/com.termux/files/usr/bin/bash
# start.sh - start MariaDB, Node server, and cloudflared tunnel

echo "Starting MariaDB..."
mysqld_safe > /dev/null 2>&1 &

echo "Waiting for MariaDB to initialize..."
sleep 5

echo "Starting Node server..."
node backend/server.js > /dev/null 2>&1 &

echo "Waiting for Node server to listen..."
sleep 2

echo "Starting Cloudflare tunnel..."
# For quick tunnel:
cloudflared tunnel --url http://127.0.0.1:3000
# For named tunnel, comment the above line and uncomment below:
# cloudflared tunnel run myapp-tunnel
