require_relative 'user'
require_relative 'resource'
require_relative 'booking'
require_relative 'errors'

# 1. Create at least two users
u1 = User.new(id: 1, name: "Alice", role: "student")
u2 = User.new(id: 2, name: "Bob", role: "instructor")

# 2. Create at least two resources
r1 = Resource.new(id: 1, name: "Projector", category: "AV")
r2 = Resource.new(id: 2, name: "Laptop", category: "Computer")

puts "--- Demonstration Start ---"

# 3. Create one valid booking
puts "Booking #{r1.name} for #{u1.name}..."
b1 = Booking.new(user: u1, resource: r1)
puts "Booking status: #{b1.status}"
puts "Resource available? #{r1.available?}"

# 4. Try to create a conflicting booking
puts "\nTrying to book #{r1.name} for #{u2.name} while it's already booked..."
begin
  Booking.new(user: u2, resource: r1)
rescue BookingError => e
  # 5. Show that the conflict is blocked
  puts "Caught expected error: #{e.message}"
end

# 6. Cancel the first booking
puts "\nCancelling the booking for #{r1.name}..."
b1.cancel
puts "Booking status: #{b1.status}"

# 7. Show that the resource becomes available again
puts "Resource available? #{r1.available?}"

puts "\nBooking #{r1.name} for #{u2.name} now that it's free..."
b2 = Booking.new(user: u2, resource: r1)
puts "Booking status: #{b2.status}"
puts "--- Demonstration End ---"
