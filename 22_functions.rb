# functions

=begin
-starts with def keyword
-ends with end keyword
-can have parameters
-has a name
=end

puts "\n\n"

puts "Functions without return"
def greet
  puts "Hello from greet function"
end
greet #function call

puts "\nfunctions with return"
def add(a,b)
  return a+b
end
puts add(3,6)


# implicit return in ruby
def implicit_return(a,b)
  a+b
  a*b  #last evaluated expression is returned (this is implicit return)
end
puts implicit_return(4,5);


def default_argument(name="Abhi")
  puts "Welcome our Guest #{name}"
end
default_argument("John")
default_argument()


puts "\nSplat operator in functions\n"

def splat_function(*args)
  if args.count==1
    puts "single argument passed: #{args[0]}"
  end
  if args.count==2
    puts "two arguments passed: #{args[0]} and #{args[1]} "
  end
end
splat_function("hello")
splat_function("hello","world")


puts "\n"

def splat_arguments_start(first_args,*args)
  puts "first argument is #{first_args}"
  if args.count==1
    puts "1 argument passed in splat: #{args[0]}"
  elsif(args.count==2)
    puts "2 arguments passed in splat: #{args[0]} and #{args[1]}"
  end
end
splat_arguments_start("first","argument1","last");


puts "\n"
def splat_arguments_start_end(first_args,*args,last_args)
  puts "first argument is #{first_args}"
  if args.count==1
    puts "1 argument passed in splat: #{args[0]}"
  elsif args.count==2
    puts "2 arguments passed in splat: #{args[0]} and #{args[1]}"
  end
  puts "last argument is #{last_args}"
end

splat_arguments_start_end("first","argument1","last");


