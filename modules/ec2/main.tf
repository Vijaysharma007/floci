resource "aws_instance" "this" {
  ami                    = "ami-00000000"
  instance_type          = "t2.micro"
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]

  # Production-grade User Data Script
  user_data = <<-EOF
              #!/bin/bash
              # 1. Update and install essential core tools
              dnf update -y
              dnf install -y python3 python3-pip git procps-ng ncurses net-tools

              # 2. Install Flask web framework
              pip3 install flask gunicorn

              # 3. Pull / create production application
              mkdir -p /opt/app
              cat << 'APP' > /opt/app/app.py
              from flask import Flask, jsonify
              import os

              app = Flask(__name__)

              @app.route('/')
              def index():
                  return jsonify({
                      "status": "healthy",
                      "environment": "production-local",
                      "message": "Deployment Successful via Automated Terraform Pipeline!"
                  })

              if __name__ == '__main__':
                  app.run(host='0.0.0.0', port=80)
              APP

              # 4. Start production WSGI server in background
              nohup gunicorn --bind 0.0.0.0:80 --workers 2 --pythonpath /opt/app app:app > /var/log/app.log 2>&1 &
              EOF

  tags = {
    Name        = var.instance_name
    Environment = "Production"
    ManagedBy   = "Terraform"
  }
}