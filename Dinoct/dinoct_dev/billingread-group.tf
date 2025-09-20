resource "aws_iam_group_policy" "billing-read-group-policy" {
  name  = "billingread-policy"
  group = "${aws_iam_group.billing-read.id}"

  policy = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Action": [
        "sts:AssumeRole"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:iam::${var.master_account_number}:role/${var.billing_read_role}"
    }
  ]
}
EOF
}

resource "aws_iam_group" "billing-read" {
  name = "${var.billingread-group-name}"
  path = "/"
}
resource "aws_iam_group_membership" "billing-read" {
  name = "billingread-group-membership"
  users = [
      "${aws_iam_user.user11.name}",
      "${aws_iam_user.user15.name}",
   
  ]
  group = "${aws_iam_group.billing-read.name}"
}

