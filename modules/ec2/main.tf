resource "aws_security_group" "terraform_module_ec2_sg" {
	name	= "${server_name}.sg"
	description = "allow ssh and http port"
		
# SECURITY GROUP ....

	ingress {
		from_port = 22
		to_port   = 22
		protocol  = "tcp"
		cidr_blocks = ["0.0.0.0/0"]
	}


	ingress {
		from_port = 80
		to_port   = 80
		protocol  = "tcp"
		cidr_blocks = ["0.0.0.0/0"]
	}



# EC2 INSTANCE.....

resource "aws_instance" "our_ec2" {
	ami	= var.ami
	type	= var.instance_type
	key_name = var.key_name


	vpc_security_group_ids = [aws_security_group.our_ec2.id]

	tags = {
		Name = var.server.name
		}
}
