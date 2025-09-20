resource "aws_iam_role" "iam-admin-role" {
  name = "${var.iamadmin-role-name}"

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

resource "aws_iam_role_policy" "iam-admin-role-policy" {
 name = "${var.iamadmin-role-policy-name}"
 role = "${aws_iam_role.iam-admin-role.id}"

 policy = <<EOF
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Action": [
                "ec2:Accept*",
                "ec2:Allocate*",
                "ec2:Assign*",
                "ec2:Associate*",
                "ec2:Attach*",
                "ec2:Authorize*",
                "ec2:BundleInstance",
                "ec2:Cancel*",
                "ec2:ConfirmProductInstance",
                "ec2:Copy*",
                "ec2:Create*",
                "ec2:Delete*",
                "ec2:DeregisterImage",
                "ec2:Describe*",
                "ec2:Detach*",
                "ec2:Disable*",
                "ec2:Disassociate*",
                "ec2:Enable*",
                "ec2:Get*",
                "ec2:Import*",
                "ec2:Modify*",
                "ec2:MonitorInstances",
                "ec2:MoveAddressToVpc",
                "ec2:Purchase*",
                "ec2:RebootInstances",
                "ec2:RegisterImage",
                "ec2:RejectVpcPeeringConnection",
                "ec2:ReleaseAddress",
                "ec2:ReleaseHosts",
                "ec2:Replace*",
                "ec2:ReportInstanceStatus",
                "ec2:Request*",
                "ec2:Reset*",
                "ec2:RestoreAddressToClassic",
                "ec2:RevokeSecurityGroupEgress",
                "ec2:RevokeSecurityGroupIngress",
                "ec2:RunScheduledInstances",
                "ec2:StartInstances",
                "ec2:StopInstances",
                "ec2:TerminateInstances",
                "ec2:Unassign*",
                "ec2:UnmonitorInstances",
                "ec2:UpdateSecurityGroupRuleDescriptionsEgress",
                "ec2:UpdateSecurityGroupRuleDescriptionsIngress"
            ],
            "Effect": "Allow",
            "Resource": "*"
        },
        {
            "Effect": "Allow",
            "Action": "ec2:RunInstances",
            "Resource": "*",
            "Condition": {
                "ForAllValues:StringLike": {
                    "ec2:InstanceType": [
                        "t1.micro",
                        "t2.micro",
                        "t2.nano",
                        "t2.small",
                        "t2.medium",
                        "t2.large",
			                  "t3.micro",
                        "t3.small",
                        "t3.medium",
                        "t3a.small",
                        "t3a.medium",
                        "m1.small",
                        "m1.medium",
                        "m1.large",
                        "m3.medium",
                        "m3.large",
                        "m4.large",
                        "r3.large",
                        "r4.large",
                        "c1.medium",
                        "c3.large",
                        "c4.large",
                        "c5.large",
                        "c5a.large"     
                    ]
                }
            }
        },
        {
            "Sid": "AllowAllResource",
            "Action": [
                "iam:*",
                "iam:Get*",
                "acm:*",
                "kms:*",
                "autoscaling:*",
                "cloudtrail:*",
                "cloudwatch:*",
                "logs:*",
                "elasticloadbalancing:*",
                "glacier:*",
                "aws-marketplace:*",
                "aws-marketplace-management:*",
                "rds:*",
                "route53:*",
                "route53domains:*",
                "s3:*",
                "sns:*",
                "sqs:*",
                "events:*",
                "ssm:*",
                "ses:*",
                "lambda:*",
                "secretsmanager:*",
                "tag:GetResources",
                "dynamodb:*",
                "elasticbeanstalk:*",
                "cloudformation:*",
                "elasticache:*",
                "cognito-identity:*",
                "cognito-idp:*",
                "trustedadvisor:*",
                "eks:*",
                "ram:*",
                "mgn:*",
                "config:*",
                "cloudtrail:*",
                "dms:*",
                "mgh:*",
                "codebuild:*",
                "codedeploy:*",
                "codepipeline:*",
                "cloudshell:*"

            ],
            "Effect": "Allow",
            "Resource": "*"
        }
    ]
}
EOF
}
