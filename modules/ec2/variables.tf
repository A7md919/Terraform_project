variable "public_subnets" {
  type = list(string)
}

variable "private_subnets" {
  type = list(string)
}

variable "key_name" {
  type = string
}

variable "public_key_path" {
  type = string
}

variable "instance_type" {
  type = string
}

variable "alb_target_arn" {
  type = string
}

variable "public_alb_tg_arn" {
  type = string
}

variable "proxy_sg_id" {
  type = string
}

variable "backend_sg_id" {
  type = string
}

variable "project_name" {
  type = string
}

variable "tags" {
  type = map(string)
}

