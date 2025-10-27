class NumberStringParser
  DEFAULT_DELIMITERS = [",", "\n"].freeze

  def initialize(input)
    @input = input.to_s
  end

  # The portion after the delimeter substring
  def body
    return @input unless custom_delimeter?
    _, rest = @input.split("\n", 2)
    rest.to_s
  end

  # Array of delimiters including defaults and any custom ones
  def delimiters
    return DEFAULT_DELIMITERS unless custom_delimeter?

    hdr = custom_delimeter_line
    custom =
      if hdr.include?("[")
        # //[*][%] or //[***]
        hdr.scan(/\[(.*?)\]/).flatten
      else
        # //;\n  (single-char or even multi-char without brackets)
        [hdr[2..]]
      end

    (DEFAULT_DELIMITERS + custom).uniq
  end

  # Regex to split the body safely
  def delimiters_regex
    Regexp.union(delimiters)
  end

  # Array of string numbers in the body
  def parts
    body.split(delimiters_regex).reject(&:empty?)
  end

  # Array of integers
  def numbers
    parts.map(&:to_i)
  end

  private

  def custom_delimeter?
    @input.start_with?("//") && @input.include?("\n")
  end

  def custom_delimeter_line
    return nil unless custom_delimeter?
    @input.split("\n", 2).first # e.g. "//;\n" or "//[***]\n"
  end
end
