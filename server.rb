#!/usr/bin/env ruby
# A simple local server for the AdGenius static site.
# Run: ruby server.rb
# Then open http://localhost:8080 in your browser.

require 'webrick'
require 'tmpdir'

port = (ENV['PORT'] || 8080).to_i
dir = File.expand_path(File.dirname(__FILE__))

# WEBrick has trouble with trailing spaces in directory names on macOS.
# We create a temporary symlink to work around this.
link = File.join(Dir.tmpdir, "genai-creative-www-#{Time.now.to_i}")
File.symlink(dir, link)

at_exit do
  begin
    File.delete(link) if File.symlink?(link)
  rescue => e
    # ignore cleanup errors
  end
end

server = WEBrick::HTTPServer.new(:Port => port, :DocumentRoot => link)

server.mount_proc '/health' do |req, res|
  res.content_type = 'text/plain'
  res.body = 'OK'
end

trap 'INT' do
  puts "\nShutting down server..."
  server.shutdown
end

puts "=================================================="
puts "  AdGenius server running at"
puts "  http://localhost:#{port}"
puts "=================================================="
puts "  Press Ctrl+C to stop"
puts "=================================================="

server.start
