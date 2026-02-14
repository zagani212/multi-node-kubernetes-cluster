variable "instance_type" {
  type = string
}

variable "ami" {
  type = string
}

variable "ec2_count" {
  type    = number
  default = 1
}

variable "subnet_id" {
  type = string
}

variable "sg_id" {
  type = string
}