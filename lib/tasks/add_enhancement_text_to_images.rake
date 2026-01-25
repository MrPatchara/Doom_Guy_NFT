namespace :equipment do
  desc "Add enhancement level text to equipment images"
  task add_enhancement_text: :environment do
    require 'vips'
    
    # Path to ruler images
    image_dir = Rails.root.join('app', 'assets', 'images', 'equipment', 'ruler')
    
    unless File.directory?(image_dir)
      puts "Directory not found: #{image_dir}"
      exit
    end
    
    # Define border colors based on enhancement level (RGB values)
    border_styles = {
      0 => { color: [150, 150, 150], name: 'Gray' },        # Common
      1 => { color: [150, 150, 150], name: 'Gray' },        
      2 => { color: [100, 200, 100], name: 'Green' },       # Uncommon
      3 => { color: [100, 200, 100], name: 'Green' },       
      4 => { color: [100, 150, 255], name: 'Blue' },        # Rare
      5 => { color: [100, 150, 255], name: 'Blue' },        
      6 => { color: [200, 100, 255], name: 'Purple' },      # Epic
      7 => { color: [200, 100, 255], name: 'Purple' },      
      8 => { color: [255, 150, 50], name: 'Orange' },       # Legendary
      9 => { color: [255, 150, 50], name: 'Orange' },       
      10 => { color: [255, 215, 0], name: 'Gold' }          # Mythic
    }
    
    # Process each level from +0 to +10
    (0..10).each do |level|
      image_file = image_dir.join("ruler+#{level}.png")
      
      unless File.exist?(image_file)
        puts "Image not found: #{image_file}"
        next
      end
      
      begin
        # Load image with Vips
        image = Vips::Image.new_from_file(image_file.to_s)
        
        # Get image dimensions
        width = image.width
        height = image.height
        
        # Ensure image has alpha channel
        if image.bands == 3
          image = image.bandjoin(255)
        end
        
        # Create dark red background (RGB + Alpha)
        dark_red_r = Vips::Image.black(width, height) + 60
        dark_red_g = Vips::Image.black(width, height) + 20
        dark_red_b = Vips::Image.black(width, height) + 20
        dark_red_a = Vips::Image.black(width, height) + 255
        dark_red_bg = dark_red_r.bandjoin([dark_red_g, dark_red_b, dark_red_a])
        
        # Composite image on dark red background
        image = dark_red_bg.composite(image, :over)
        
        # Add border based on enhancement level
        border_width = 5 + (level * 0.8).to_i  # Thicker border for higher levels
        border_style = border_styles[level]
        border_color = border_style[:color]
        
        # Create border by embedding image
        bordered_image = image.embed(
          border_width, border_width,
          width + (border_width * 2), height + (border_width * 2),
          background: border_color
        )
        
        # Calculate new dimensions after border
        new_width = bordered_image.width
        new_height = bordered_image.height
        
        # Calculate font size and position for text
        font_size = [(new_width * 0.13).to_i, 22].max
        padding = (new_width * 0.07).to_i
        
        # Create text label
        text = "+#{level}"
        
        # Create text image
        text_img = Vips::Image.text(text, 
          dpi: font_size * 5,
          font: 'sans-serif bold'
        )
        
        # Resize text
        scale = font_size / text_img.height.to_f * 1.8
        text_img = text_img.resize(scale)
        
        text_width = text_img.width
        text_height = text_img.height
        
        # Position text in bottom-right corner
        x_position = new_width - text_width - padding
        y_position = new_height - text_height - padding
        
        # Create colored text layers
        # Black for outline
        black_layer = Vips::Image.black(text_width, text_height)
        black_layer = black_layer.bandjoin([black_layer, black_layer])
        black_layer = black_layer.bandjoin(text_img)
        
        # Gold for main text
        gold_r = Vips::Image.black(text_width, text_height) + 255
        gold_g = Vips::Image.black(text_width, text_height) + 215
        gold_b = Vips::Image.black(text_width, text_height) + 0
        gold_layer = gold_r.bandjoin([gold_g, gold_b])
        gold_layer = gold_layer.bandjoin(text_img)
        
        # Composite text with outline
        result = bordered_image
        
        # Add black outline (multiple offsets for thickness)
        offsets = [-3, -2, -1, 0, 1, 2, 3]
        offsets.each do |offset_x|
          offsets.each do |offset_y|
            next if offset_x == 0 && offset_y == 0
            result = result.composite(black_layer, :over,
              x: x_position + offset_x,
              y: y_position + offset_y
            )
          end
        end
        
        # Add gold text on top
        result = result.composite(gold_layer, :over,
          x: x_position,
          y: y_position
        )
        
        # Save the image
        result.write_to_file(image_file.to_s)
        
        puts "✓ Added '+#{level}' with dark red bg and #{border_style[:name]} border to #{File.basename(image_file)}"
      rescue => e
        puts "✗ Error processing #{File.basename(image_file)}: #{e.message}"
        puts e.backtrace.first(3)
      end
    end
    
    puts "\nFinished processing all ruler images!"
  end
end
