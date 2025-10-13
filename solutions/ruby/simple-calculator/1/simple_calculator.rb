class SimpleCalculator
  class UnsupportedOperation < StandardError
  end
  
  ALLOWED_OPERATIONS = ['+', '/', '*'].freeze

  def self.calculate(first_operand, second_operand, operation)
    unless operation && ALLOWED_OPERATIONS.include?(operation)
      raise UnsupportedOperation, "Unknown operation: #{operation}"
    end

    unless first_operand.is_a?(Numeric) && second_operand.is_a?(Numeric)
      raise ArgumentError, "Arguments must be numbers"
    end

    if operation == '/' && second_operand == 0
      return "Division by zero is not allowed."
    end
    
    calculation = case operation
             when '+' then first_operand + second_operand
             when '*' then first_operand * second_operand
             when '/' then first_operand / second_operand
             end
    
    "#{first_operand} #{operation} #{second_operand} = #{calculation}"
  end
end
