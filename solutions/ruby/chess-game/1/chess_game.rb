module Chess
  RANKS = 1..8
  FILES = 'A'..'H'

  def self.valid_square?(rank, file)
    return RANKS.include?(rank) && FILES.include?(file)
  end

  def self.nickname(first_name, last_name)
    return first_name.upcase[..1] + last_name.upcase[-2..]
  end

  def self.move_message(first_name, last_name, square)
    file = square[0]
    rank = square[1..].to_i
    if valid_square?(rank, file)
      return "#{nickname(first_name, last_name)} moved to #{square}"
    else
      return "#{nickname(first_name, last_name)} attempted to move to #{square}, but that is not a valid square"
    end
  end
end
