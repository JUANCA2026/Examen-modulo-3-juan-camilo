# Consultamos la región actual configurada en el provider de AWS
data "aws_region" "current" {}

# Generamos la URL pública del sitio web alojado en S3
output "website_url" {
  value = "http://${aws_s3_bucket.this.bucket}.s3-website-${data.aws_region.current.name}.amazonaws.com"
}