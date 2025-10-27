require 'minitest/autorun'
require_relative '../string_calculator'

class TestStringCalculator < Minitest::Test
 
  def setup
    @calculator = StringCalculator.new
  end

  def test_return_zero_for_empty_string
    assert_equal 0, @calculator.add("")
  end

  def test_integration_return_number_for_single_number
    assert_equal 1, @calculator.add("1")
  end

  def test__integration_add_comma_seprated_numbers
    assert_equal 6, @calculator.add("1,5")
  end

  def test_integration_add_for_multiple_numbers
    assert_equal 15, @calculator.add("1,2,3,4,5")
  end

  def test_integration_add_with_newline_and_comma
    assert_equal 6, @calculator.add("1\n2,3")
  end

  def test_integration_add_for_cusom_delimeter
    assert_equal 8, @calculator.add("//;\n1;2,5")
  end

  def test_add_throw_error_for_negative_numbers
    error = assert_raises(ArgumentError) do
      @calculator.add("1,-2,3,-4")
    end

    assert_equal "negative numbers not allowed -2,-4", error.message 
  end 
end
