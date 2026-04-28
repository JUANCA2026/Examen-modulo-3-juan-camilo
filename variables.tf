##En este archivo estoy definiendo las variables, más no los valores que van a tomar

# La variable región me permite definir en qué región de AWS se crearán los recursos  
variable "region" {
  description = "Región de AWS donde se desplegarán los recursos"
  type        = string
}
# La variable bucket name me permite asignar el nombre del bucket
variable "bucket_name" {
  description = "Nombre único del bucket S3"
  type        = string
}
# Finalmemnte la variable tags me permite asignar etiquetas a los recursos que despliegue en AWS
variable "tags" {
  description = "Tags obligatorios para los recursos"
  type        = map(string)
}