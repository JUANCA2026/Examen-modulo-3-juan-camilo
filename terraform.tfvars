## En este file vamos a asignar los valores de las variables que definimos en el archivo variables.tf

# Definimos la región donde se desplegarán los recursos
region = "us-east-1" ## En este caso seleccionamos nort virginia, que es donde siempre hemos trabajado

# Nombre del bucket
bucket_name = "examen-mod3-juancamilo" ## Es el nombre que le asigno a mi bucket

# Ahora asignó los tags, en este caso son los 3 obligatorios que estan en el examen
tags = {
  Environment = "dev"
  Owner       = "JuanCamiloUrbano" ## asigno mi nombre porque yo soy quien esta desplegando los recursos
  Project     = "Betek"
}