resource "aws_db_subnet_group" "main" {
  name = "final-project-db-subnet-group"

  subnet_ids = [
    var.public_subnet_id,
    var.private_subnet_id
  ]

  tags = {
    Name = "final-project-db-subnet-group"
  }
}

resource "aws_security_group" "rds_sg" {
  name        = "final-project-rds-sg"
  description = "Security group for RDS"
  vpc_id      = var.vpc_id

  ingress {
    description = "PostgreSQL access"
    from_port   = 5432
    to_port     = 5432
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }

  egress {
    description = "Allow all outbound"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}