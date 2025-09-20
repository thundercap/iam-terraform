resource "aws_iam_user" "user1" {
 name = "${var.user1}"
 path = "/"
}

resource "aws_iam_access_key" "user1" {
 user = "${aws_iam_user.user1.name}"
}

resource "aws_iam_user" "user2" {
  name = "${var.user2}"
  path = "/"
  force_destroy = true
}

resource "aws_iam_access_key" "user2" {
  user = "${aws_iam_user.user2.name}"
}

resource "aws_iam_user" "user3" {
  name = "${var.user3}"
  path = "/"
}
resource "aws_iam_access_key" "user3" {
  user = "${aws_iam_user.user3.name}"
}

resource "aws_iam_user" "user4" {
  name = "${var.user4}"
  path = "/"
}

resource "aws_iam_user_login_profile" "user4" {
  user    = "${aws_iam_user.user4.name}"
  pgp_key = "keybase:nidhin_dinoct"
}

output "password4" {
  value = "${aws_iam_user_login_profile.user4.encrypted_password}"
}

resource "aws_iam_user" "user5" {
  name = "${var.user5}"
  path = "/"
}
resource "aws_iam_user_login_profile" "user5" {
  user    = "${aws_iam_user.user5.name}"
  pgp_key = "keybase:kavya_dinoct"
}

output "password5" {
  value = "${aws_iam_user_login_profile.user5.encrypted_password}"
}

#resource "aws_iam_user" "user6" {
#  name = "${var.user6}"
#  path = "/"
#}

#resource "aws_iam_user_login_profile" "user6" {
#  user    = "${aws_iam_user.user6.name}"
#  pgp_key = "keybase:nidhin_dinoct"
#}

#output "password6" {
#  value = "${aws_iam_user_login_profile.user6.encrypted_password}"
#}

#resource "aws_iam_user" "user7" {
 # name = "${var.user7}"
#  path = "/"
#}

#resource "aws_iam_user_login_profile" "user7" {
#  user    = "${aws_iam_user.user7.name}"
#  pgp_key = "keybase:nidhin_dinoct"
#}

#output "password7" {
#  value = "${aws_iam_user_login_profile.user7.encrypted_password}"
#}

resource "aws_iam_user" "user8" {
  name = "${var.user8}"
  path = "/"
}

resource "aws_iam_user_login_profile" "user8" {
  user    = "${aws_iam_user.user8.name}"
  pgp_key = "keybase:kavya_dinoct"
}

output "password8" {
  value = "${aws_iam_user_login_profile.user8.encrypted_password}"
}

resource "aws_iam_user" "user9" {
  name = "${var.user9}"
  path = "/"
}

resource "aws_iam_user_login_profile" "user9" {
  user    = "${aws_iam_user.user9.name}"
  pgp_key = "keybase:nidhin_dinoct"
}

output "password9" {
  value = "${aws_iam_user_login_profile.user9.encrypted_password}"
}

resource "aws_iam_user" "user10" {
 name = "${var.user10}"
  path = "/"
}

resource "aws_iam_user_login_profile" "user10" {
  user    = "${aws_iam_user.user10.name}"
  pgp_key = "keybase:nidhin_dinoct"
}

output "password10" {
  value = "${aws_iam_user_login_profile.user10.encrypted_password}"
}

resource "aws_iam_user" "user11" {
 name = "${var.user11}"
 path = "/"
}

resource "aws_iam_user_login_profile" "user11" {
  user    = "${aws_iam_user.user11.name}"
  pgp_key = "keybase:kavya_dinoct"
}

output "password11" {
  value = "${aws_iam_user_login_profile.user11.encrypted_password}"
}

#resource "aws_iam_user" "user12" {
# name = "${var.user12}"
 #path = "/"
#}

#resource "aws_iam_user_login_profile" "user12" {
#  user    = "${aws_iam_user.user12.name}"
#  pgp_key = "keybase:kavya_dinoct"
#}

#output "password12" {
#  value = "${aws_iam_user_login_profile.user12.encrypted_password}"
#}

#resource "aws_iam_user" "user13" {
# name = "${var.user13}"
# path = "/"
#}

#resource "aws_iam_user_login_profile" "user13" {
#  user    = "${aws_iam_user.user13.name}"
#  pgp_key = "keybase:nidhin_dinoct"
#}

#output "password13" {
#  value = "${aws_iam_user_login_profile.user13.encrypted_password}"
#}

resource "aws_iam_user" "user14" {
 name = "${var.user14}"
 path = "/"
}

resource "aws_iam_user_login_profile" "user14" {
  user    = "${aws_iam_user.user14.name}"
  pgp_key = "keybase:nidhin_dinoct"
}

output "password14" {
  value = "${aws_iam_user_login_profile.user14.encrypted_password}"
}


resource "aws_iam_user" "user15" {
 name = "${var.user15}"
 path = "/"
}

resource "aws_iam_user_login_profile" "user15" {
  user    = "${aws_iam_user.user15.name}"
  pgp_key = "keybase:srees"
}

output "password15" {
  value = "${aws_iam_user_login_profile.user15.encrypted_password}"
}

#resource "aws_iam_user" "user16" {
# name = "${var.user16}"
# path = "/"
#}

#resource "aws_iam_user_login_profile" "user16" {
#  user    = "${aws_iam_user.user16.name}"
#  pgp_key = "keybase:srees"
#}

#output "password16" {
#  value = "${aws_iam_user_login_profile.user16.encrypted_password}"
#}

resource "aws_iam_user" "user17" {
 name = "${var.user17}"
 path = "/"
}

resource "aws_iam_user_login_profile" "user17" {
  user    = "${aws_iam_user.user17.name}"
  pgp_key = "keybase:srees"
}

output "password17" {
  value = "${aws_iam_user_login_profile.user17.encrypted_password}"
}

resource "aws_iam_user" "user18" {
 name = "${var.user18}"
 path = "/"
}

resource "aws_iam_user_login_profile" "user18" {
  user    = "${aws_iam_user.user18.name}"
  pgp_key = "keybase:srees"
}

output "password18" {
  value = "${aws_iam_user_login_profile.user18.encrypted_password}"
}

resource "aws_iam_user" "user19" {
 name = "${var.user19}"
 path = "/"
}

resource "aws_iam_user_login_profile" "user19" {
  user    = "${aws_iam_user.user19.name}"
  pgp_key = "keybase:srees"
}

output "password19" {
  value = "${aws_iam_user_login_profile.user19.encrypted_password}"
}

resource "aws_iam_user" "user20" {
 name = "${var.user20}"
 path = "/"
}

resource "aws_iam_user_login_profile" "user20" {
  user    = "${aws_iam_user.user20.name}"
  pgp_key = "keybase:srees"
}

output "password20" {
  value = "${aws_iam_user_login_profile.user20.encrypted_password}"
}