variable "project_name" {
  description = "Name of the project"
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9-]+$", var.project_name))
    error_message = "Project name must contain only lowercase letters, numbers, and hyphens."
  }
}

variable "environment" {
  description = "Environment name (nprod or prod)"
  type        = string

  validation {
    condition     = contains(["nprod", "prod"], var.environment)
    error_message = "Environment must be 'nprod' or 'prod'."
  }
}
