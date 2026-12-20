variable "cluster_name" {}

variable "scale_up_actions" {
  type = list(string)
}

variable "scale_down_actions" {
  type = list(string)
}
