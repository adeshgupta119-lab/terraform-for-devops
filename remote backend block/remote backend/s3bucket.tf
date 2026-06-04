resource "aws_s3_bucket" "s3_bucket" {
  bucket = "state-file-bucket-adesh"

  tags = {
    Name        = "state-file-bucket-adesh"
    Environment = "Production"
  }

}