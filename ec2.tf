# Key Pair
resource "aws_key_pair" "my_key" {
  key_name   = "terra-key-ec2"
  public_key = file("terra-key-ec2.pub")
}

resource "aws_instance" "Web-Server" {
  ami           = "ami-0d351f1b760a30161"
  instance_type = "t2.micro"
  key_name      = aws_key_pair.my_key.key_name
  user_data    = file("install_nginx.sh")
  
  # Root Block Device for Web Server
  root_block_device {
    volume_size           = 8
    volume_type           = "gp3"
    delete_on_termination = true 
  }
  tags = {
    Name = "Web-Server"
  }
}



# Security Group for Web Server
resource "aws_security_group" "web_sg" {
  name        = "web-server-sg"
  description = "Allow HTTP and HTTPS traffic"

  # Inbound Rule for HTTP
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # Allows access from anywhere
  }

  # Inbound Rule for HTTPS
  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # Allows access from anywhere
  }

  # Inbound Rule for SSH  
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] 
  }

  # Outbound Rules (Required for Nginx installation updates)
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}


resource "aws_instance" "Backend-Server" {
  ami           = "ami-0d351f1b760a30161"
  instance_type = "t2.micro"
  key_name      = aws_key_pair.my_key.key_name
  
   # Root Block Device for Backend Server
root_block_device {
    volume_size           = 10
    volume_type           = "gp3"
    delete_on_termination = true # Recommended: auto-deletes volume when instance is destroyed
  }

  tags = {
    Name = "Backend-Server"
  }
}


# Security Group for Backend Server
resource "aws_security_group" "backend_sg" {
  name        = "backend-server-sg"
  description = "Allow SSH traffic only"

  # Inbound Rule for SSH
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # Change to your specific IP range for better security
  }

  # Outbound Rules
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
