#!/bin/bash
yum update -y
yum install -y nginx
systemctl enable nginx
systemctl start nginx

cat > /usr/share/nginx/html/index.html <<'EOF'
<html>
  <head><title>Resume</title></head>
  <body>
    <h1>Titiksha_Tripathi_ Resume</h1>
    <p>This is a sample static resume page. Replace with your resume content.</p>
  </body>
</html>
EOF
