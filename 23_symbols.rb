# symbols 

=begin
Symbols are like strings, except they are code.
-have better performance than strings
-takes less memory than strings
-unique copy 
-immutable
=end

puts "\n\n"

actors={
  :tom_cruise=>"top gun",
  :rock=>"jumanji",
  :dev_patel=>"lion"
}

puts actors

puts "\nstrings ids changes\n"
 puts "hello".object_id
 puts "hello".object_id

puts "\n Symbols ids remain same as they have single instance\n"
puts :hello.object_id
puts :hello.object_id

