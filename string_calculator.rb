require_relative 'services/number_string_parser'
class StringCalculator

  def add(numbers)
    return 0 if numbers.empty?

    NumberStringParser.new(numbers).numbers.sum
  end

end
