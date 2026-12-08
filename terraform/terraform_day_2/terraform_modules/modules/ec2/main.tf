  resource "aws_instance" "aws_instance_1" {
  ami           = "ami-0be8bc659bf376130"
  instance_type =  var.instance_type

   tags = {
     Name = "terraform_ec2"
   }
 }
