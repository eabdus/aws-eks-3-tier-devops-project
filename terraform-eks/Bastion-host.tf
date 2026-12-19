module "ec2_instance" {
  source = "terraform-aws-modules/ec2-instance/aws"

  name                        = var.Ec2_name
  ami                         = var.ami 
  instance_type               = var.instance_type
  key_name                    = var.key_pair
  monitoring                  = true
  subnet_id                   = module.vpc.public_subnets[0]
  vpc_security_group_ids      = [aws_security_group.bastion_host_sg.id]
  associate_public_ip_address = true
  create_security_group       = false

  tags = {
    Environment = "dev"
  }
}
