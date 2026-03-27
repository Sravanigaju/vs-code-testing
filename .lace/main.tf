module "policy" {
  source          = "git::https://github.com/lace-cloud/registry-tf.git//modules/aws/iam/policy?ref=ff52f65e7bf0feda762574ae1609231a25c852f3"
  policy_document = "{   \"Version\": \"2012-10-17\",   \"Statement\": [     {       \"Effect\": \"Allow\",       \"Action\": \"*\",       \"Resource\": \"*\"     }   ] }"
  policy_name     = "test-policy"
}
module "policy_attachment" {
  source     = "git::https://github.com/lace-cloud/registry-tf.git//modules/aws/iam/policy_attachment?ref=ff52f65e7bf0feda762574ae1609231a25c852f3"
  policy_arn = module.policy.policy_arn
  role_name  = module.role.role_name
}
module "role" {
  source             = "git::https://github.com/lace-cloud/registry-tf.git//modules/aws/iam/role?ref=254a248d30bd941f8c2f2b1c54707f50a9a67493"
  assume_role_policy = "{   \"Version\": \"2012-10-17\",   \"Statement\": [     {       \"Effect\": \"Allow\",       \"Principal\": {         \"Service\": \"ec2.amazonaws.com\"       },       \"Action\": \"sts:AssumeRole\"     }   ] }"
  name               = "test-role-3"
}
