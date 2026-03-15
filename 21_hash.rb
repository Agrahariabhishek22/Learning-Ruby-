# Dictionaries

=begin
  Dictionaries,key-value pairs,hashes
  # In Ruby, a Hash is the concrete implementation of the general concept known as a dictionary or associative array.
=end

puts "\nHello Ruby!"

dictionary={
  "one"=>"ek","two"=>"do","three"=>"teen"
  };
puts dictionary["one"]

# colon(:) syntax in ruby signifies symbol neither variable nor string
my_hash=Hash.new(0)
my_hash["Hello"]="Abhi";
my_hash[:age]=25
my_hash[:language]=["Ruby","python","javascript"];
my_hash["age"]=30
my_hash[5]="Count";

puts my_hash
puts my_hash["last_name"]


# looping on hashes
my_hash.each do |key,value|
  puts "key #{key} has value #{value}"
end

print "\nOnly keys:\n"
my_hash.each_key do |key|
  puts "Key is #{key}"
end

print "\nOnly values:\n"
my_hash.each_value do |value|
  puts "value is #{value}"
end

# Hash methods
puts "\n\n"

puts my_hash.keys  #prints all keys in array format
puts my_hash.values #prints all values in array format
puts my_hash.fetch(:age)  #fetch value for given key
puts my_hash.length #number of key-value pairs in hash


# merge dictionarys
puts dictionary.merge(my_hash)

