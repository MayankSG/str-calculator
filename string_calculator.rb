class StringCalculator

  def add(numbers)
    return 0 if numbers.empty?

    delimiters = parse_custom_delimiter(numbers)
    nums = parse_numbers(numbers).split(delimiters).map(&:to_i)
    nums.reduce(0, :+)
  end

  private

  def parse_numbers(numbers)
    return numbers.split("\n", 2)[1] if numbers.start_with?("//")
    numbers
  end

  # Parse custom delimiter if present
  def parse_custom_delimiter(numbers)
    return /,|\n/ unless numbers.start_with?("//")

    custom_delimiter = numbers.split("\n", 2)[0][2..-1]
    delimiters = [custom_delimiter, "\n", ","]
    return Regexp.union(delimiters)
  end
end
