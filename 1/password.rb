class Password

  DIAL = 0..99

  RE = REGEX = {
    direction: /^(?<left>L)|(?<right>R)/,
    clicks:  /\d+$/,
  }

  OPERATION = ->(direction) { direction == 'R' ? :+ : :- }

  @@dial = DIAL.size / 2
  @@times_pointed_at_zero = 0

  def self.decode(rotations)
    rotations.each do |rotation|
      # parse each 'rotation' ultimately to get clicks and operation
      direction = rotation.match(RE[:direction])[0]
      clicks = rotation.match(RE[:clicks])[0].to_i
      operation = OPERATION[direction]

      new(clicks, operation).calculate
    end

    @@times_pointed_at_zero
  end

  private

  attr_accessor :dial,
                :operation,
                :result

  def initialize(clicks, operation)
    self.dial = @@dial            # ex: 98
    self.operation = operation    # ex: :+, :-
    self.result = dial.send operation, clicks
  end

  def wrap
    until DIAL.include? result
      if result < DIAL.first
        self.result += DIAL.size
      end

      if result > DIAL.last
        self.result -= DIAL.size
      end
    end
  end

  public

  def calculate
    wrap unless DIAL.include? result

    if result.zero?
      @@times_pointed_at_zero += 1
    end

    @@dial = result
  end

end
