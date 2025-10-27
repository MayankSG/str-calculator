require "pry"
class StringCalculator

  def add(numbers)
    return 0 if numbers.empty?

    # Updated to handle both commas and newlines as delimiters
    nums = numbers.split(/,|\n/).map(&:to_i)
    nums.reduce(0, :+)
  end
end
