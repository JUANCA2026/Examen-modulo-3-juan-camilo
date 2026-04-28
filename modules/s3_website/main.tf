# En este archivo creamos el bucket en S3, posteriormente lo configuramos con sitio web 
# Creamos el bucket S3 donde se alojará la página web
resource "aws_s3_bucket" "this" {
  bucket = var.bucket_name # Nombre del bucket recibido como variable

  tags = var.tags # Aplicamos los tags obligatorios
}

# Configuramos el bucket para que funcione como sitio web estático
resource "aws_s3_bucket_website_configuration" "this" {
  bucket = aws_s3_bucket.this.id

  index_document {
    suffix = "index.html" # Archivo principal que se mostrará
  }
}

# Permitimos el acceso público al bucket
resource "aws_s3_bucket_public_access_block" "this" {
  bucket = aws_s3_bucket.this.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

# Definimos la política pública para que cualquiera pueda acceder al sitio
resource "aws_s3_bucket_policy" "public" {
  bucket = aws_s3_bucket.this.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.this.arn}/*"
      }
    ]
  })

  depends_on = [aws_s3_bucket_public_access_block.this]
}

# Subimos el archivo index.html al bucket
resource "aws_s3_object" "index" {
  bucket = aws_s3_bucket.this.id
  key    = "index.html"
  source = "${path.module}/../../index.html" # Ruta del archivo local

  content_type = "text/html"
}