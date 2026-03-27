data "aws_ami" "al2023_latest" {
    most_recent = true
    filter {
        name = "name"
        values = ["al2023-ami-2023.*"]
    }
    filter {
        name = "architecture"
        values = ["x86_64"]
    }

    owners = ["amazon"]
}

output "aws_latest_ami" {
  description = "The most recent aws al2023 ami id"
  value = data.aws_ami.al2023_latest.id
}

resource "aws_instance" "web" {
  ami = data.aws_ami.al2023_latest.id
  instance_type = "t2.micro" 

  tags = {
    Name: "zap-teste"
  }
}