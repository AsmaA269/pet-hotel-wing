variable "owner" {
  type        = string
  description = "The name of the wing owner"
}

variable "location" {
  type        = string
  description = "Azure region where the pet wing will be created"
  default     = "northeurope"
}

variable "wing_name" {
  type        = string
  description = "Name shown on the pet hotel wing"
}

variable "guests" {
  type        = list(string)
  description = "List of pets staying in the wing"
}
