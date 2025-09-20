resource "aws_iam_group_policy" "servicedesk-group-policy" {
  name  = "${var.servicedesk-policy-name}"
  group = "${aws_iam_group.servicedesk.id}"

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
         "arn:aws:iam::${var.dinoct_account_number}:role/${var.servicedesk_readonly_role}",
         "arn:aws:iam::${var.rs_account_number}:role/${var.servicedesk_readonly_role}"
      ]
    }
  ]
}
EOF
}

#Creates group

resource "aws_iam_group" "servicedesk" {
  name = "${var.servicedesk-group-name}"
  path = "/"
}

resource "aws_iam_group_membership" "servicedesk" {
  name = "${var.servicedesk-group_membership}"

  users = [
    "${aws_iam_user.user5.name}",
    "${aws_iam_user.user9.name}",
    "${aws_iam_user.user10.name}",
  #  "${aws_iam_user.user13.name}", #Albin
    "${aws_iam_user.user14.name}",
  # "${aws_iam_user.user16.name}"
    "${aws_iam_user.user17.name}",
    "${aws_iam_user.user18.name}",
    "${aws_iam_user.user19.name}",
    "${aws_iam_user.user20.name}"

  ]
  group = "${aws_iam_group.servicedesk.name}"
}
