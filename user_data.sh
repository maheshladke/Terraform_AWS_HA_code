#!/bin/bash
set -e

# Update package lists
apt-get update

# Install Apache web server
apt-get install -y apache2

# Enable Apache modules
a2enmod rewrite
a2enmod headers

# Create a simple health check file
cat > /var/www/html/index.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>High Availability Application</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            text-align: center;
            padding: 50px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        .container {
            background: rgba(0, 0, 0, 0.3);
            padding: 30px;
            border-radius: 10px;
            max-width: 500px;
            margin: 0 auto;
        }
        h1 {
            margin: 0;
            font-size: 2.5em;
        }
        p {
            font-size: 1.2em;
            margin: 10px 0;
        }
        .hostname {
            background: rgba(0, 0, 0, 0.5);
            padding: 10px;
            border-radius: 5px;
            font-family: monospace;
            word-break: break-all;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🚀 High Availability Application</h1>
        <p>Deployment Successful!</p>
        <p>Instance ID: <span class="hostname" id="instanceId">Loading...</span></p>
        <p>Availability Zone: <span class="hostname" id="az">Loading...</span></p>
    </div>
    <script>
        // Fetch instance metadata
        fetch('http://169.254.169.254/latest/meta-data/instance-id')
            .then(r => r.text())
            .then(d => document.getElementById('instanceId').textContent = d);
        
        fetch('http://169.254.169.254/latest/meta-data/placement/availability-zone')
            .then(r => r.text())
            .then(d => document.getElementById('az').textContent = d);
    </script>
</body>
</html>
EOF

# Create health check endpoint
echo "OK" > /var/www/html/health

# Start and enable Apache
systemctl start apache2
systemctl enable apache2

# Log completion
echo "Application deployment completed at $(date)" > /var/log/user-data.log
