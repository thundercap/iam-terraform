resource "aws_iam_group_policy" "users-group-policy" {
  name  = "${var.users-group-policy-name}"
  group = "${aws_iam_group.users.id}"

  policy = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "AllowResourcesReadOnly",
      "Action": [
                "cloudwatch:ListMetrics",
                "cloudwatch:GetMetricStatistics",
                "cloudwatch:Describe*",
                "logs:DescrbeLogGroups",
                "logs:DescribeLogStreams",
                "logs:FilterLogEvents",
                "iam:ChangePassword",
                "iam:ListAccessKeys",
                "iam:UpdateLoginProfile",
                "ec2:Describe*",
                "autoscaling:Describe*",
                "rds:Describe*",
                "rds:ListTagsForResource",
                "s3:List*",
                "route53:List*",
                "rds:Describe*",
                "elasticloadbalancing:Describe*",
                "sns:List*",
                "glacier:List*",
                "cloudtrail:List*",
                "glacier:List*",
                "glacier:Describe*"
      ],
      "Effect": "Allow",
      "Resource": "*"
    },
        {
            "Sid": "DenyAWSPortal",
            "Action": "aws-portal:*",
            "Effect": "Deny",
            "Resource": "*"
        },
       {
            "Sid": "AllowViewAccountInfo",
            "Effect": "Allow",
            "Action": [
                "iam:GetAccountPasswordPolicy",
                "iam:GetAccountSummary"
            ],
            "Resource": "*"
        },
        {
            "Sid": "AllowManageOwnPasswords",
            "Effect": "Allow",
            "Action": [
                "iam:ChangePassword",
                "iam:GetUser",
                "iam:CreateLoginProfile",
                "iam:DeleteLoginProfile",
                "iam:GetLoginProfile",
                "iam:UpdateLoginProfile"
            ],
            "Resource": "arn:aws:iam::${var.dev_account_number}:user/$${aws:username}"
        },
        {
            "Sid": "AllowManageOwnAccessKeys",
            "Effect": "Allow",
            "Action": [
                "iam:CreateAccessKey",
                "iam:DeleteAccessKey",
                "iam:ListAccessKeys",
                "iam:UpdateAccessKey"
            ],
            "Resource": "arn:aws:iam::${var.dev_account_number}:user/$${aws:username}"
        },
        {
            "Sid": "AllowManageOwnSSHPublicKeys",
            "Effect": "Allow",
            "Action": [
                "iam:DeleteSSHPublicKey",
                "iam:GetSSHPublicKey",
                "iam:ListSSHPublicKeys",
                "iam:UpdateSSHPublicKey",
                "iam:UploadSSHPublicKey"
            ],
            "Resource": "arn:aws:iam::${var.dev_account_number}:user/$${aws:username}"
        }
          
  ]
 }
EOF
}

## Add inline policy 
resource "aws_iam_group_policy" "AllowManageVirtualMFA" {
    name        = "AllowManageVirtualMFA"
    group = "${aws_iam_group.users.id}"
    policy      = <<POLICY
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "AllowUsersToCreateEnableResyncTheirOwnVirtualMFADevice",
      "Effect": "Allow",
      "Action": [
        "iam:CreateVirtualMFADevice",
        "iam:EnableMFADevice",
        "iam:ResyncMFADevice"
      ],
      "Resource": [
        "arn:aws:iam::${var.dev_account_number}:mfa/$${aws:username}",
        "arn:aws:iam::${var.dev_account_number}:user/$${aws:username}"
      ]
    },
    {
      "Sid": "AllowUsersToDeactivateDeleteTheirOwnVirtualMFADevice",
      "Effect": "Allow",
      "Action": [
        "iam:DeactivateMFADevice",
        "iam:DeleteVirtualMFADevice"
      ],
      "Resource": [
        "arn:aws:iam::${var.dev_account_number}:mfa/$${aws:username}",
        "arn:aws:iam::${var.dev_account_number}:user/$${aws:username}"
      ],
      "Condition": {
        "Bool": {
          "aws:MultiFactorAuthPresent": true
        }
      }
    },
    {
      "Sid": "AllowUsersToListMFADevicesandUsersForConsole",
      "Effect": "Allow",
      "Action": [
        "iam:ListMFADevices",
        "iam:ListVirtualMFADevices",
        "iam:ListUsers"
      ],
      "Resource": "*"
    }
  ]
}
POLICY
}


## Add inline policy 
resource "aws_iam_group_policy" "ForceMFAAndAllowMFAManagement" {
    name        = "ForceMFAAndAllowMFAManagement"
    group = "${aws_iam_group.users.id}"
    policy      = <<POLICY1
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "AllowAllUsersToListAccounts",
      "Effect": "Allow",
      "Action": [
        "iam:ListAccountAliases",
        "iam:ListUsers"
      ],
      "Resource": [
        "arn:aws:iam::${var.dev_account_number}:user/*"
      ]
    },
    {
      "Sid": "AllowIndividualUserToListTheirMFA",
      "Effect": "Allow",
      "Action": [
        "iam:ListVirtualMFADevices",
        "iam:ListMFADevices"
      ],
      "Resource": [
        "arn:aws:iam::${var.dev_account_number}:mfa/*",
        "arn:aws:iam::${var.dev_account_number}:user/$${aws:username}"
      ]
    },
    {
      "Sid": "AllowIndividualUserToManageThierMFA",
      "Effect": "Allow",
      "Action": [
        "iam:CreateVirtualMFADevice",
        "iam:DeactivateMFADevice",
        "iam:DeleteVirtualMFADevice",
        "iam:EnableMFADevice",
        "iam:ResyncMFADevice"
      ],
      "Resource": [
        "arn:aws:iam::${var.dev_account_number}:mfa/$${aws:username}",
        "arn:aws:iam::${var.dev_account_number}:user/$${aws:username}"
      ]
    },
    {
      "Sid": "DoNotAllowAnythingOtherThanAboveUnlessMFAd",
      "Effect": "Deny",
      "NotAction": "iam:*",
      "Resource": "*",
      "Condition": {
        "Null": {
          "aws:MultiFactorAuthAge": "true"
        }
      }
    }
  ]
}
POLICY1
} 

#######




resource "aws_iam_group" "users" {
  name = "${var.users-group-name}"
  path = "/"
}

resource "aws_iam_group_membership" "users" {
  name = "${var.users-group_membership}"

  users = [
    "${aws_iam_user.user1.name}",
    "${aws_iam_user.user2.name}",
    "${aws_iam_user.user3.name}",
    "${aws_iam_user.user4.name}",
    "${aws_iam_user.user5.name}",
    #"${aws_iam_user.user6.name}",
    #"${aws_iam_user.user7.name}",
    "${aws_iam_user.user8.name}",
    "${aws_iam_user.user9.name}",
    "${aws_iam_user.user10.name}",
    "${aws_iam_user.user11.name}",
  # "${aws_iam_user.user12.name}",
  # "${aws_iam_user.user13.name}", #Albin
    "${aws_iam_user.user14.name}",
   #"${aws_iam_user.user15.name}",
   #"${aws_iam_user.user16.name}"
    "${aws_iam_user.user17.name}",
    "${aws_iam_user.user18.name}",
    "${aws_iam_user.user19.name}",
    "${aws_iam_user.user20.name}"

  ]

  group = "${aws_iam_group.users.name}"
}
