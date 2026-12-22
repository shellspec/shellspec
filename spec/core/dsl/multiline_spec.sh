# shellcheck shell=sh disable=SC2288

Describe 'Multiline arguments'
  It 'preserves DSL keywords in a single-quoted expectation'
    When run printf '%s\n' first 'Example marker' 'Specify marker' 'Todo marker' 'It marker'
    The stdout should equal 'first
Example marker
Specify marker
Todo marker
It marker'
  End

  It 'preserves DSL keywords in a double-quoted expectation'
    When run printf '%s\n' 'first "quoted"' 'End marker'
    The stdout should equal "first \"quoted\"
End marker" # A comment with an unmatched '
    The status should be success
  End

  It 'preserves DSL keywords in an assignment'
    expected='first
Example marker'
    When run printf '%s\n' first 'Example marker'
    The stdout should equal "$expected"
  End

  It 'runs a command with a multiline argument'
    When run printf '%s\n' 'first
Example marker'
    The line 2 of stdout should equal 'Example marker'
  End

  It 'preserves a backslash continuation after the closing quote'
    When run printf '%s\n' 'first
Example marker' \
      'last'
    The line 3 of stdout should equal last
  End

  It 'continues to translate the next example'
    When call printf '%s' "# a literal quote '"
    The stdout should equal "# a literal quote '"
    The stdout should equal "$(printf "%s" "# a literal quote '")"
  End
End
