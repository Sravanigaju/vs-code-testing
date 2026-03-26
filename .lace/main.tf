module "bucket" {
  source = "git::https://github.com/lace-cloud/registry-tf.git//modules/aws/s3/bucket?ref=9451c7cffba19f0d891dd19212e0e5c54b4d6ab0"

  bucket = "sravani-test-bucket-123"
}

