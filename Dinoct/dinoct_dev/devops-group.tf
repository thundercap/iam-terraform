resource "aws_iam_group_policy" "devops-group-policy" {
  name  = "${var.devops-policy-name}"
  group = "${aws_iam_group.devops.id}"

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
         "arn:aws:iam::${var.dev_account_number}:role/${aws_iam_role.devops-role.name}",
         "arn:aws:iam::${var.dev_account_number}:role/${aws_iam_role.tech-admin-role.name}",
         "arn:aws:iam::${var.rs_account_number}:role/${var.groupadmin_role}",
         "arn:aws:iam::${var.dinoct_account_number}:role/${var.groupadmin_role}",
         "arn:aws:iam::${var.master_account_number}:role/${var.master_devops_role}"
      ]
    }
  ]
}
EOF
}

resource "aws_iam_group" "devops" {
  name = "${var.devops-group-name}"
  path = "/"
}


resource "aws_iam_group_membership" "devops" {
  name = "${var.devops-group-membership}"

  users = [
    "${aws_iam_user.user3.name}",
    "${aws_iam_user.user4.name}",
    "${aws_iam_user.user5.name}",
  # "${aws_iam_user.user6.name}",
    "${aws_iam_user.user9.name}",
    "${aws_iam_user.user10.name}",
  # "${aws_iam_user.user12.name}",
  # "${aws_iam_user.user13.name}",
    "${aws_iam_user.user14.name}",
    "${aws_iam_user.user17.name}",
  #  "${aws_iam_user.user16.name}"
      "${aws_iam_user.user18.name}",
      "${aws_iam_user.user19.name}",
      "${aws_iam_user.user20.name}"
  ]

  group = "${aws_iam_group.devops.name}"
}
