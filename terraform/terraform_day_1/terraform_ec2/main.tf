  resource "aws_instance" "practicing-terra-ec2" {
  ami           = "ami-0be8bc659bf376130"
  instance_type =  var.instance_type
  
   tags = { 
     Name = "terra-try"
   }
 }  
  output "ec2_instance_name" {
    value = aws_instance.practicing-terra-ec2.ami
  
}


