resource "aws_key_pair" "key" {
  key_name   = "key"
  public_key = file("../keys/key.pub")
}

resource "aws_instance" "main" {
  count           = var.ec2_count
  ami             = var.ami
  instance_type   = var.instance_type
  key_name        = aws_key_pair.key.id
  security_groups = [var.sg_id]
  subnet_id       = var.subnet_id
  tags = {
    Name = "Instance"
  }
}