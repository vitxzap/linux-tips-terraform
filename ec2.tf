resource "aws_instance" "web" {
  ami = "ami-0b636fa791bb0970c"
  instance_type = "t2.micro" 

  tags = {
    Name: "zap-teste"
  }
}