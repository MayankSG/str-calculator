require 'minitest/autorun'
require_relative '../services/number_string_parser'

class TestNumberStringParser < Minitest::Test

  def test_body_without_custom_delimiter
    @parser = NumberStringParser.new("1,2,3")
    assert_equal "1,2,3", @parser.body
  end

  def test_body_with_custom_delimiter
    @parser = NumberStringParser.new("//;\n1;2;3")
    assert_equal "1;2;3", @parser.body
  end

  def test_delimiters_without_custom
    @parser = NumberStringParser.new("1,2,3")
    assert_equal [",", "\n"], @parser.delimiters
  end

  def test_delimiters_with_single_custom
    @parser = NumberStringParser.new("//;\n1;2;3")
    assert_equal [",", "\n", ";"], @parser.delimiters
  end
end
