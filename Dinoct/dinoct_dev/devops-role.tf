#Devops Role

resource "aws_iam_role" "devops-role" {
  name = "${var.devops-role-name}"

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
## Manage Services, Create Service Linked roles and Manged own password
resource "aws_iam_role_policy" "devops-role-policy" {
  name = "${var.devops-role-policy-name}"
  role = "${aws_iam_role.devops-role.id}"

  policy = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
            "Sid": "VisualEditor1",
            "Effect": "Allow",
            "Action": [
                "ec2:CreateImage"
            ],
            "Resource": [
                "arn:aws:ec2:*::snapshot/*",
                "arn:aws:ec2:*:512244112598:instance/*",
                "arn:aws:ec2:*::image/*"
            ]
    },
    
    {
      "Sid": "AllowResources",
      "Action": [
        "autoscaling:Describe*",
        "autoscaling:Put*",
        "autoscaling:Set*",
        "autoscaling:UpdateAutoScalingGroup",
        "cloudwatch:*",
        "logs:DescrbeLogGroups",
        "logs:DescribeLogStreams",
        "logs:FilterLogEvents",
        "iam:ListRoles",
        "iam:PassRole",
        "iam:ListAccessKeys",
        "iam:List*",
        "iam:Get*",
        "sts:AssumeRole",
        "backup:*",
        "ec2:Describe*",
        "ec2:StartInstances",
        "ec2:StopInstances",
        "ec2:RebootInstances",
        "ec2:AuthorizeSecurityGroupIngress", 
        "ec2:RevokeSecurityGroupIngress",
        "ec2:AuthorizeSecurityGroupEgress", 
        "ec2:RevokeSecurityGroupEgress",
        "ec2:ModifySecurityGroupRules",
        "ec2:UpdateSecurityGroupRuleDescriptionsIngress", 
        "ec2:UpdateSecurityGroupRuleDescriptionsEgress",
        "ec2:DeleteSecurityGroup",
        "elasticloadbalancing:Describe*",
        "elasticloadbalancing:Modify*",
        "elasticloadbalancing:Set*",
        "rds:Describe*",
        "s3:CreateBucket",
        "s3:Get*",
        "s3:List*",
        "s3:RestoreObject",
        "glacier:Describe*",
        "glacier:Get*",
        "glacier:List*",
        "route53:List*",
        "route53:Get*",
        "route53:Update",
        "sns:List*",
        "sns:Set*",
        "sns:Get*",
        "ecs:Describe*",
        "ecs:List*",
        "eks:DescribeCluster",
        "eks:DescribeNodeGroup",
        "eks:ListClusters",
        "eks:ListNodeGroups"

      ],
      "Effect": "Allow",    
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
    "Effect": "Allow",
    "Action": [
                "iam:CreateServiceLinkedRole",
                "iam:CreateRole",
                "iam:AttachRolePolicy",
                "iam:PassRole",
                "iam:CreatePolicy",
                "iam:GetRolePolicy",
                "iam:PutRolePolicy"
              ],
    "Resource": [
       "arn:aws:iam::*:policy/*",
       "arn:aws:iam::*:role/service-role/*"
       ]
    }

 

  ]
}
EOF
}

