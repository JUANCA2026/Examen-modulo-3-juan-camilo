# En este archivo defineimos las variables que el módulo necesita para crear y etiquetar el bucket S3
# Variable que recibe desde el módulo principal el nombre del bucket S3
variable "bucket_name" {
  type = string
}

#En este caso la variable tags, recibe los tags obligatorios para aplicarlos a los recursos
variable "tags" {
  type = map(string)
}