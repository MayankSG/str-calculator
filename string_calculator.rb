require_relative 'services/number_string_parser'
class StringCalculator

  def add(numbers)
    return 0 if numbers.empty?

    numbers = NumberStringParser.new(numbers).numbers
    check_negatives(numbers)
    numbers.sum
  end

  private

  def check_negatives(numbers)
    negatives = numbers.select { |n| n < 0 }
    return if negatives.empty?

    raise ArgumentError, "negative numbers not allowed #{negatives.join(',')}"
  end
end
