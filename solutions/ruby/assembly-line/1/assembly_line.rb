class AssemblyLine
  STANDARD_CARS_PRODUCED_PER_HOUR = 221
  
  def initialize(speed)
    @speed = speed
  end

  def production_rate_per_hour
    if @speed < 1 or @speed > 10
      raise ArgumentError, "Speed must be between 1 and 10"
    elsif @speed >= 1 and @speed <= 4
      return (@speed * STANDARD_CARS_PRODUCED_PER_HOUR).to_f
    elsif @speed >= 5 and @speed <= 8
      return @speed * STANDARD_CARS_PRODUCED_PER_HOUR * 0.9
    elsif @speed == 9
      return @speed * STANDARD_CARS_PRODUCED_PER_HOUR * 0.8
    elsif @speed == 10
      return @speed * STANDARD_CARS_PRODUCED_PER_HOUR * 0.77
    end
  end

  def working_items_per_minute
    (production_rate_per_hour/60).floor
  end
end
