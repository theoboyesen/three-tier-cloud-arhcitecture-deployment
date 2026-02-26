#!/bin/bash

# Update system
dnf update -y

# Install Node.js
dnf install -y nodejs

# Create app directory
mkdir -p /opt/app
cd /opt/app

# Create server.js
cat << 'EOF' > server.js
const http = require("http");
const os = require("os");

const PORT = 80;

const server = http.createServer((req, res) => {
  if (req.url === "/health") {
    res.writeHead(200, { "Content-Type": "text/plain" });
    res.end("OK");
    return;
  }

  res.writeHead(200, { "Content-Type": "text/html" });
  res.end(`
    <h1>3-Tier Application</h1>
    <p>Hostname: ${os.hostname()}</p>
  `);
});

server.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
});
EOF

# Create package.json
cat << 'EOF' > package.json
{
  "name": "three-tier-app",
  "version": "1.0.0",
  "scripts": {
    "start": "node server.js"
  }
}
EOF

# Start app
npm start &

# NOTE:
# This script represents the documented deployment process for the application tier.
# It is not actively used in the running infrastructure for this project.