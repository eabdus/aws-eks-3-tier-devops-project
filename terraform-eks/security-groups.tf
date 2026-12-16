# #for eks worker
# resource "aws_security_group" "all_worker_mgmt" {
#   name   = "all_worker_management"
#   vpc_id = module.vpc.vpc_id
# }

# resource "aws_security_group_rule" "all_worker_mgmt_ingress" {
#   description       = "allow inbound traffic from eks"
#   from_port         = 0
#   protocol          = "-1"
#   to_port           = 0
#   security_group_id = aws_security_group.all_worker_mgmt.id
#   type              = "ingress"
#   cidr_blocks = [
#     "10.0.0.0/8",
#     "172.16.0.0/12",
#     "192.168.0.0/16",
#   ]
# }

# resource "aws_security_group_rule" "all_worker_mgmt_egress" {
#   description       = "allow outbound traffic to anywhere"
#   from_port         = 0
#   protocol          = "-1"
#   security_group_id = aws_security_group.all_worker_mgmt.id
#   to_port           = 0
#   type              = "egress"
#   cidr_blocks       = ["0.0.0.0/0"]
# }

resource "aws_security_group" "jumphost_server" {
  vpc_id      = module.vpc.vpc_id
  description = "Allowing Jenkins, Sonarqube, SSH Access"

  ingress = [
    for port in [22, 443, 8080, 9000, 9090, 3306, 80] : {
      description      = "TLS from VPC"
      from_port        = port
      to_port          = port
      protocol         = "tcp"
      ipv6_cidr_blocks = ["::/0"]
      self             = false
      prefix_list_ids  = []
      security_groups  = []
      cidr_blocks      = ["0.0.0.0/0"]
    }
  ]

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = var.sg-name
  }
}