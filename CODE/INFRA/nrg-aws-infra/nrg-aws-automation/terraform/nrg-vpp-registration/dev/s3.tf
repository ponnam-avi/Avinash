resource "aws_s3_bucket" "vpp_reg_dev_bucket"{
    bucket = "${local.common_name_prefix}-bucket"

    tags = {
        "nrg:Component" = "bucket"
    }
}