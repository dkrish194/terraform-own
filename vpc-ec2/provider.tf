terraform{
    required_providers {
      aws = {
        source = "hashicorp/aws"
        version = "~> 6.0"
      }
    }

    backend "s3" {
      bucket = "roboshop-dev-krishna"        // bucket name  should be unique
    #   bucket = "${var.project}-${var.environment}-krishna"       
      key = "dev/vpc-ec2" // key should be unique within bucket 
    #   key = "${var.project}-${var.environment}"
      use_lockfile = true 
      encrypt = false
      region = "us-east-1"
    }
}