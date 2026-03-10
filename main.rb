require_relative "lib/item"
require_relative "lib/receipt"

class InputParser
  def self.parse(input)
    input.strip.lines.map { |line| parse_line(line.strip) }.compact
  end

  def self.parse_line(line)
    return nil if line.empty?

    parts = line.split(" ")
    quantity = parts.first.to_i
    price = parts.last.to_f
    name = parts[1..-3].join(" ")

    Item.new(
      quantity: quantity,
      name: name,
      unit_price: price,
      foreign: name.include?("imported")
    )
  end

  private_class_method :parse_line
end

Dir.glob("inputs/*.txt").sort.each do |file|
  items = InputParser.parse(File.read(file))
  receipt = Receipt.new(items: items)
  puts "#{File.basename(file, '.txt')}:"
  puts receipt
  puts
end
