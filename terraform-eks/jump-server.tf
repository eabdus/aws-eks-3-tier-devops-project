module "ec2_instance" {
  source = "terraform-aws-modules/ec2-instance/aws"

  name = "jump-server"

  instance_type               = "t3.medium"
  key_name                    = "netflixkey"
  monitoring                  = true
  subnet_id                   = module.vpc.public_subnets[0]
  vpc_security_group_ids      = [aws_security_group.jump_server.id]
  associate_public_ip_address = true


  tags = {
    Environment = "demo"
  }
}
