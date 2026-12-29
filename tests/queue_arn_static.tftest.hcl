mock_provider "aws" {}

run "standard_queue" {
  command = plan

  variables {
    name = "orders"
  }

  assert {
    condition     = output.queue_name == "orders" && endswith(output.queue_arn_static, ":orders")
    error_message = "The standard queue name and static ARN should both end in orders."
  }
}

run "fifo_without_suffix" {
  command = plan

  variables {
    name       = "orders"
    fifo_queue = true
  }

  assert {
    condition     = output.queue_name == "orders.fifo" && endswith(output.queue_arn_static, ":orders.fifo")
    error_message = "The static ARN should include the suffix added to the FIFO queue name."
  }
}

run "fifo_with_suffix" {
  command = plan

  variables {
    name       = "orders.fifo"
    fifo_queue = true
  }

  assert {
    condition     = output.queue_name == "orders.fifo" && endswith(output.queue_arn_static, ":orders.fifo")
    error_message = "An explicit .fifo suffix should appear exactly once in both outputs."
  }
}

run "readme_fifo_example" {
  command = plan

  variables {
    name       = "fifo"
    fifo_queue = true
    tags       = { Environment = "dev" }
  }

  assert {
    condition     = output.queue_name == "fifo.fifo" && endswith(output.queue_arn_static, ":fifo.fifo")
    error_message = "The static ARN should identify the fifo.fifo queue in the README example."
  }
}
