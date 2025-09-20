resource "aws_iam_group_policy" "billing-admin-group-policy" {
  name  = "${var.billingadmin-policy-name}"
  group = "${aws_iam_group.billing-admins.id}"

  policy = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Action": [
        "sts:AssumeRole"
      ],
      "Effect": "Allow",
      "Resource": [ "arn:aws:iam::${var.dev_account_number}:role/${aws_iam_role.billing-admin-role.name}",
                    "arn:aws:iam::${var.master_account_number}:role/${var.groupadmin_role}" ]
    }
  ]
}
EOF
}

resource "aws_iam_group" "billing-admins" {
  name = "${var.billingadmins-group-name}"
  path = "/"
}
resource "aws_iam_group_membership" "billing-admin" {
  name = "${var.billingadmins-group-membership}"
  users = [
      "${aws_iam_user.user8.name}"
  ]
  group = "${aws_iam_group.billing-admins.name}"
}
