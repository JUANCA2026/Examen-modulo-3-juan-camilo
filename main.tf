##Este archivo llama al módulo que crea toda la infraestructura del sitio web en S3 usando los valores definidos en variables.

# invocamos el módulo encargado de crear y configurar el sitio web estático en S3
module "s3_website" {
  source = "./modules/s3_website" # Ruta local donde está ubicado el módulo

  bucket_name = var.bucket_name # Se envía al módulo el nombre del bucket definido en terraform.tfvars
  tags        = var.tags        # Se envían los tags obligatorios para aplicarlos a los recursos
}