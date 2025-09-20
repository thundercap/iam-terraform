resource "aws_iam_group_policy" "tech-admins-group-policy" {
  name  = "${var.techadmin-policy-name}"
  group = "${aws_iam_group.tech-admins.id}"

  policy = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Action": [
        "sts:AssumeRole"
      ],
      "Effect": "Allow",
      "Resource": [
          "arn:aws:iam::${var.dev_account_number}:role/${aws_iam_role.tech-admin-role.name}",
          "arn:aws:iam::${var.dev_account_number}:role/${aws_iam_role.iam-admin-role.name}",
          "arn:aws:iam::${var.rs_account_number}:role/${var.groupadmin_role}",
          "arn:aws:iam::${var.dinoct_account_number}:role/${var.groupadmin_role}",
          "arn:aws:iam::${var.master_account_number}:role/${var.master_devops_role}",
          "arn:aws:iam::${var.master_account_number}:role/${var.master_techops_role}"

       ]
    }
  ]
}
EOF
}

resource "aws_iam_group" "tech-admins" {
  name = "${var.techadmin-group-name}"
  path = "/"
}

resource "aws_iam_group_membership" "techadmins" {
  name = "${var.techadmin_group_membership}"

  users = [
     "${aws_iam_user.user8.name}",
#     "${aws_iam_user.user7.name}",
#    "${aws_iam_user.user9.name}",
     "${aws_iam_user.user11.name}",
     "${aws_iam_user.user4.name}"
  ]
  group = "${aws_iam_group.tech-admins.name}"
}
