data "aws_iam_policy_document" "assume_role_policy" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      identifiers = var.trusted_arns
      type        = var.policy_type
    }
  }
}

resource "aws_iam_role" "this" {
  name                 = var.role_name
  description          = var.role_description
  max_session_duration = var.max_session_duration
  path                 = var.role_path
  tags                 = var.role_tags

  assume_role_policy = data.aws_iam_policy_document.assume_role_policy.json
}


resource "aws_iam_role_policy_attachment" "managed_policy" {
  for_each   = toset(var.managed_policy_names)
  policy_arn = "arn:aws:iam::aws:policy/${each.key}"
  role       = aws_iam_role.this.id
}

resource "aws_iam_role_policy" "inline_policy" {
  for_each = var.inline_policies

  name   = each.key
  policy = each.value
  role   = aws_iam_role.this.id
}
