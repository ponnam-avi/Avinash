

data "archive_file" "lambda_at_edge_zip" {
  type        = "zip"
  output_path = "${var.function_handler_name}.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/${var.template_filename}.js.tftpl",var.template_file_map)  
    filename = "${var.function_handler_name}.mjs"
  }
}

resource "aws_lambda_function" "lambda_at_edge_function" {
  filename         = data.archive_file.lambda_at_edge_zip.output_path
  function_name    = "${var.function_name}"
  role             = "${var.lae_execution_role_arn}"
  handler          = "${var.function_handler_name}.handler"
  runtime          = "${var.function_runtime}"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.lambda_at_edge_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.lambda_at_edge_zip
  ]

  tags = "${var.function_tags}"
}