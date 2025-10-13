module Port
  # TODO: define the 'IDENTIFIER' constant
  IDENTIFIER = :PALE

  def self.get_identifier(city)
    city.upcase[0...4].to_sym
  end

  def self.get_terminal(ship_identifier)
    cargo = ship_identifier.to_s.upcase[0...3]
    if cargo == 'OIL' or cargo == 'GAS'
      return :A
    else
      return :B
    end
  end
end
