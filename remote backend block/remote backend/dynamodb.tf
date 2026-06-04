resource "aws_dynamodb_table" "basic-dynamodb-table" {
  name         = "state-file-table-adesh"
  billing_mode = "PAY_PER_REQUEST"

  hash_key = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}
  