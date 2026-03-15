# Proc 

# Proc ka full form hai Procedure. Simple bhasa me: Proc ek "Saved Block" hai.
# procs can be called over and over without rewriting  them
# they can be assigned to variable and passed around like any other object
# procs can be called explicitly using the call method.
# valled using '&'

# Agar Block "Khula hua khana" hai (abhi khao warnaa kharab ho jayega), toh Proc "Tiffin Box" hai. Usme code pack karo, bag me rakho, aur jab marzi tab kholo.

# syntax: proc.new {BLock....}
# to run proc use .call method

# Proc banana (Code ko variable me save karna)
my_code = Proc.new { puts "Main ek saved code hu! 💾" }

# Abhi kuch print nahi hoga. Code sirf save hua hai.
# Proc chalana 
my_code.call


# Why Use Procs? it reduce repetition
group1 = [1, 2, 3]
group2 = [10, 20, 30]

group1.each { |n| puts n * 2 } # Code repeat hua
group2.each { |n| puts n * 2 } # Code fir repeat hua

# original array do not got changed
puts group1

# now use proc to reduce repetition
# making proc
doubler=Proc.new {|n| puts n*2}

# now using proc 
# & ka kaam: Ye Proc (Object) ko wapas Block me convert karta hai taaki .each usko samajh sake.

group1.each(&doubler)
group2.each(&doubler)

multiple_of_5=Proc.new {|num| num%5==0}

print (1..100).select(&multiple_of_5)


puts "\n\n"
numbers_array=[1,2,3,4,5];

strings_array=numbers_array.map(&:to_s);
puts strings_array