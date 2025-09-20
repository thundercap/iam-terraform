resource "aws_iam_role" "billing-admin-role" {
  name = "${var.billingadmin-role}"

  assume_role_policy = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::${var.dev_account_number}:root"
      },
      "Action": "sts:AssumeRole",
      "Condition": {"BoolIfExists": {"aws:MultiFactorAuthPresent": true}}
    }
  ]
}
EOF
}

resource "aws_iam_role_policy" "billing-admin-role-policy" {
  name        = "${var.billingadmin-role-policy-name}"
  role = "${aws_iam_role.billing-admin-role.id}"

  policy = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "AllowResources",
      "Action": [
        "aws-portal:*"
      ],
      "Effect": "Allow",
      "Resource": "*"
    },
    {
      "Effect": "Allow",
      "Action": "s3:*",
      "Resource": [
        "arn:aws:s3:::bucketname/*"
      ]
    }
  ]
}
EOF
}
