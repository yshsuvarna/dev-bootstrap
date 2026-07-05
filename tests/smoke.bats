#!/usr/bin/env bats

@test "entrypoints parse help" {
  run bash install.sh --help
  [ "$status" -eq 0 ]
  run bash doctor.sh --help
  [ "$status" -eq 0 ]
}
