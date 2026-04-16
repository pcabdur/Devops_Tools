resource "aws_instance" "client" {
  ami           = "ami-0f58b397bc5c1f2e8"
  instance_type = "t2.micro"
  subnet_id     = aws_subnet.subnet1.id

  key_name = "my-key"   # 👈 IMPORTANT

  associate_public_ip_address = true

  tags = {
    Name = "eks-client"
  }
}