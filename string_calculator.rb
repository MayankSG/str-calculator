class StringCalculator

  def add(numbers)
    return 0 if numbers.empty?
    sum = 0
    numbers.split(',').each do |num|
      sum += num.to_i
    end
    sum
  end

end
