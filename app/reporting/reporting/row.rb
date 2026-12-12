module Reporting
  class Row
    def self.for(enrollment)
      new(enrollment.student.name, enrollment.progress)
    end

    attr_reader :label, :value

    def initialize(label, value)
      @label = label
      @value = value
    end

    def to_csv
      "#{label},#{value.respond_to?(:map) ? value.size : value}"
    end
  end
end
