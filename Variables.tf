
variable "yourname" {
  description = "Unique name for Azure resources"
  type        = string
  default     = "abdullahisaid"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "East US"
}

variable "alert_email" {
  description = "Email address for cost alerts"
  type        = string
  default     = "abdullahisaidali28@gmail.com"
}

variable "tags" {
  description = "Tags applied to Azure resources"
  type        = map(string)

  default = {
    project     = "Azure Cost Visibility Dashboard"
    owner       = "Abdullahi Said"
    environment = "dev"
    managed_by  = "Terraform"
  }
}
