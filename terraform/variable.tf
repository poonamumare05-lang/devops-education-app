
variable "region" {
  description = "AWS Region"
  type        = string
  default     = "ap-south-1"
}

variable "instance_type" {
  description = "EC2 Instance Type"
  type        = string
  default     = "c7i-flex.large"
}

variable "key_name" {
  description = "EC2 Key Pair Name"
  type        = string
  default     = "jenkinsKP"
}
