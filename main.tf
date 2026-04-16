provider "aws" {
	region = "us-east-1"
	}


module "ec2_server" {
	source = "./modules/ec2"

	ami	= var.ami
	instance_type	= var.instance_type
	key_name        = var.key_name		
	server_name	= var.server_name
	}
