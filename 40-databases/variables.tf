variable "project" {
  default = "roboshop"

}
variable "environment" {
  default = "dev"
}

variable "bastion_key_name" {
  description = "EC2 key pair used for bastion and private-server SSH access"
  type        = string
  default     = "roboshop-bastion-key"
}
