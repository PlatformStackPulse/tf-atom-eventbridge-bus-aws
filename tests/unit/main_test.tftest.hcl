# Unit Tests for tf-atom-eventbridge-bus-aws
#
# These tests use a mock AWS provider — no real AWS calls are made and no
# credentials are required. They assert on plan-KNOWN values only (the
# tf-label ID string and input pass-throughs), never on computed ARNs/IDs
# which are unknown under a mock provider.
#
# Run with:         terraform test -test-directory=tests/unit
# Run verbose:      terraform test -test-directory=tests/unit -verbose
# Run a single run: terraform test -test-directory=tests/unit -run creates_when_enabled

mock_provider "aws" {}

variables {
  namespace = "eg"
  stage     = "test"
  name      = "thing"
  enabled   = true
}

# ---------------------------------------------------------------------------
# Test: module is enabled and computes the expected tf-label ID
# ---------------------------------------------------------------------------
run "creates_when_enabled" {
  command = plan

  assert {
    condition     = output.enabled == true
    error_message = "Module should report enabled == true when var.enabled is true."
  }

  assert {
    condition     = output.id == "eg-test-thing"
    error_message = "tf-label ID should be the delimited namespace-stage-name (eg-test-thing)."
  }
}

# ---------------------------------------------------------------------------
# Test: module is disabled — creates nothing and reports disabled
# ---------------------------------------------------------------------------
run "disabled_creates_nothing" {
  command = plan

  variables {
    enabled = false
  }

  assert {
    condition     = output.enabled == false
    error_message = "Module should report enabled == false when var.enabled is false."
  }

  assert {
    condition     = output.id == ""
    error_message = "tf-label ID should be empty when the module is disabled."
  }
}
