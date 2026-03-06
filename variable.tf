variable "region_name" {
  description = "us-east-1"
  type        = string
  default     = "us-east-1"
}

variable "image" {
  default     = "ami-0f3caa1cf4417e51b" 
}

variable "instance_type" {
  default     = "t3.micro"
}

variable "key_pair" {
  default = "VEDANT1"
}

variable "sg" {
  default = ["sg-00e0020d9955d63a5"]
}