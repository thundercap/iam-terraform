#resource "aws_iam_group_policy" "iam-admins-group-policy" {
#  name  = "${var.iamadmin-policy-name}"
#  group = "${aws_iam_group.iam-admins.id}"
#
#  policy = <<EOF
#{
#  "Version": "2012-10-17",
#  "Statement": [
#    {
#      "Action": [
#        "sts:AssumeRole"
#      ],
#      "Effect": "Allow",
#      "Resource": [
#          "arn:aws:iam::${var.dev_account_number}:role/${aws_iam_role.iam-admin-role.name}",
#          "arn:aws:iam::${var.rs_account_number}:role/${var.groupadmin_role}",
#          "arn:aws:iam::${var.dinoct_account_number}:role/${var.groupadmin_role}"
#      ]
#    }
#  ]
#}
#EOF
#}
#
#resource "aws_iam_group" "iam-admins" {
#  name = "${var.iamadmin-group-name}"
#  path = "/"
#}
#
#resource "aws_iam_group_membership" "iamadmins" {
#  name = "${var.iamadmin_group_membership}"
#
#  users = [
#
#
#
#]
#  group = "${aws_iam_group.iam-admins.name}"
#}
#
