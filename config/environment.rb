# Load the Rails application.
require_relative "application"

# Initialize the Rails application with debug rescue for boot errors
begin
	Rails.application.initialize!
rescue => e
	puts "=== RAILS BOOT ERROR ==="
	puts e.message
	puts e.backtrace
	raise
end
