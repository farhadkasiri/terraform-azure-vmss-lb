#!/bin/bash

# Update system
apt-get update -y
apt-get upgrade -y

# Install Apache
apt-get install -y apache2

# Create custom index page
cat > /var/www/html/index.html <<EOF
<!DOCTYPE html>
<html>
<head>
    <title>Apache Server</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            text-align: center;
            padding: 50px;
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
        }
        h1 {
            font-size: 3em;
            margin-bottom: 20px;
        }
        .info {
            background: rgba(255, 255, 255, 0.1);
            padding: 20px;
            border-radius: 10px;
            display: inline-block;
            margin-top: 20px;
        }
    </style>
</head>
<body>
    <h1>Welcome to Apache Server</h1>
    <div class="info">
        <p><strong>Server:</strong> ${server_name}</p>
        <p><strong>Hostname:</strong> $(hostname)</p>
        <p><strong>Date:</strong> $(date)</p>
    </div>
</body>
</html>
EOF

# Start and enable Apache
systemctl start apache2
systemctl enable apache2

# Ensure Apache is running on port 80
systemctl restart apache2
