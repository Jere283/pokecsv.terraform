variable "subscription_id" {
  description = "The subscription ID for the Azure subscription"
  type        = string
}

variable "project" {
  description = "The name of the project"
  type        = string
  default     = "pokecsv" 
}

variable "environment" {
  description = "The environment for the project (e.g., dev, staging, prod)"
  type        = string
  default     = "prod"
  
}

variable "tags" {
  description = "A map of tags to assign to the resource"
  type        = map(string)
  default = {
    environment = "dev" 
    date= "July"
    created_by = "terraform" 
    application = "pokecsv" 
  }
}

variable "location" {
  description = "The Azure region where the resource will be created"
  type        = string
  default     = "Central US" ## la localizacion es donde se desplegara el recurso, en este caso en la region de US Central

}

variable "admin_sql_password" {
  description = "The administrator password for the PostgreSQL server"
  type        = string
  sensitive   = true
}

variable "docker_username" {
  description = "The Docker registry username"
  type        = string
  sensitive   = true
  
}

variable "docker_password" {
  description = "The Docker registry password"
  type        = string
  sensitive   = true

}