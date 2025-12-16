locals  {
    final-name = "${var.project}-${var.environment}-${var.component}"  // THis is expression, we can use in locals but not in variables
    ec2-tags = merge(  // This is function, we can use it in locals but not in variables.
        var.common_tags,
        {
            environment = "dev",
            version = "1.0"
        }
    )
}