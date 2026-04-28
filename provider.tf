## En este archivo configuramos la versión de Terraform y el provider de AWS, así como, la región donde se desplegarán los recursos.

terraform {
  required_version = ">= 1.5" # Definimos la versión mínima de Terraform, este código corre con versiones compatibles mayores a 1.5

  ##Estas líneas me permiten crear los recursos en AWS
  required_providers {
    aws = {
      source  = "hashicorp/aws" # Provider oficial de AWS
      version = "~> 5.0"        # Versión del provider
    }
  }
}
# Indicamos la región donde se desplegarán los recursos en AWS
provider "aws" {
  region = var.region ## aquí defino la región como una variable
}