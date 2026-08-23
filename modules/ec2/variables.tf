variable "subnet_id" {
  type = string
}

variable "security_group_id" {
  type = string
}

variable "instance_name" {
  type    = string
  default = "Floci-Production-EC2"
}

variable "bucket_name" { 
    type = string 
}