variable "location" {
  description = "Azure region"
  default     = "australiaeast"
}

variable "prefix" {
  description = "Name prefix for resources (must be globally unique for web app)"
  default     = "rickfreeapp" # change this to something unique, e.g. rickfreeapp123
}
