# En este arcchivo vamos a ontener la URL pública del sitio web creado en S3

output "website_url" {
  value = module.s3_website.website_url # Toma la URL generada por el módulo s3_website
}