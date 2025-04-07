require 'rubygems'
require 'gosu'

TOP_COLOR = Gosu::Color.new(0xFF1EB1FA)
BOTTOM_COLOR = Gosu::Color.new(0xFF1D4DB5)

module ZOrder
  BACKGROUND, PLAYER, UI = *0..2
end

module Genre
  POP, CLASSIC, JAZZ, ROCK = *1..4
end

GENRE_NAMES = ['Null', 'Pop', 'Classic', 'Jazz', 'Rock']

class ArtWork
	attr_accessor :bmp

	def initialize (file)
		@bmp = Gosu::Image.new(file)
	end
end

class Track
	attr_accessor :name, :location

	def initialize (name, location)
		@name = name
		@location = location
	end
end

class Album
	attr_accessor :title, :artist, :tracks, :file_location

	def initialize (title, artist, tracks, file_location)
		@title = title
		@artist = artist
		@tracks = tracks
		@file_location = file_location
	end
end

class MusicPlayerMain < Gosu::Window

	def initialize
	    super 1000, 800
	    self.caption = "Music Player"
		@albums = Array.new()
		read_albums(@albums)
		print_albums(@albums)
		playTrack(1,@albums[0])
		@selected_album = nil
	end

  # Put in your code here to load albums and tracks

  # Draws the artwork on the screen for all the albums

  def draw_albums albums

	artwork1 = Gosu::Image.new(@albums[2].file_location)
	artwork1.draw(32,32,ZOrder::PLAYER,0.25,0.25)
	artwork2 = Gosu::Image.new(@albums[0].file_location)
	artwork2.draw(320,32,ZOrder::PLAYER,0.1333,0.1333)
	artwork3 = Gosu::Image.new(@albums[1].file_location)
	artwork3.draw(32,320,ZOrder::PLAYER,0.1333,0.1333)
	artwork4 = Gosu::Image.new(@albums[3].file_location)
	artwork4.draw(320,320,ZOrder::PLAYER,0.125,0.125)
  end

  # Detects if a 'mouse sensitive' area has been clicked on
  # i.e either an album or a track. returns true or false

  def area_clicked(leftX, topY, rightX, bottomY)
     # complete this code
  end


  # Takes a String title and an Integer ypos
  # You may want to use the following:
  def display_track(title, ypos)
  	@track_font.draw(title, TrackLeftX, ypos, ZOrder::PLAYER, 1.0, 1.0, Gosu::Color::BLACK)
  end


  # Takes a track index and an Album and plays the Track from the Album

  def playTrack(track, album)
  	 # complete the missing code
  			@song = Gosu::Song.new(album.tracks[track].location)
  			@song.play(false)
    # Uncomment the following and indent correctly:
  	#	end
  	# end
  end

# Draw a coloured background using TOP_COLOR and BOTTOM_COLOR

	def draw_background
		Gosu.draw_quad(0, 0, TOP_COLOR, 1000, 0 , TOP_COLOR, 0, 800, BOTTOM_COLOR, 1000, 800, BOTTOM_COLOR, ZOrder::BACKGROUND)
	end

# Not used? Everything depends on mouse actions.

	def update
	end

 # Draws the album images and the track list for the selected album

	def draw
		# Complete the missing code
		draw_background
		unless @selected_album==nil
			count = @albums[@selected_album].tracks.count
			i = 0
			pos_x = 560
			pos_y = 32;	
			while i < count
				font = Gosu::Font.new(10)
				font.draw_text(@albums[@selected_album].tracks[i].name, pos_x, pos_y)
				pos_y += 20
				i += 1
			end
		end
		draw_albums(@albums)
	end

 	def needs_cursor?; true; end

	# If the button area (rectangle) has been clicked on change the background color
	# also store the mouse_x and mouse_y attributes that we 'inherit' from Gosu
	# you will learn about inheritance in the OOP unit - for now just accept that
	# these are available and filled with the latest x and y locations of the mouse click.

	def button_down(id)
		case id
	    when Gosu::MsLeft
	    	# What should happen here?
	    end
	end

def read_albums(album)
    album_file = File.new("albums.txt","r")
    count = album_file.gets.to_i
    i = 0
    while i < count
      album << read_album(album_file )
      i += 1
    end
    album_file.close
end

def print_albums(album)
	puts "Albums: "
	i = 0
	while i < album.count
		puts(album[i].title)
		i += 1
	end
end
# Reads in and returns a single track from the given file
def read_track(music_file )
	name = music_file.gets.chomp
	location = music_file.gets.chomp
	track = Track.new(name,location)
	return track
end

# Returns an array of tracks read from the given file
def read_tracks(music_file )
	
	count = music_file.gets().to_i()
  	tracks = Array.new()
	i = 0
	while i < count
		track = read_track(music_file )
		tracks[i] = track
		i += 1
	end
	return tracks
end

# Takes an array of tracks and prints them to the terminal

# Reads in and returns a single album from the given file, with all its tracks

def read_album(music_file )
	album_title = music_file.gets.chomp
	album_artist = music_file.gets.chomp
    file_location = music_file.gets.chomp
	tracks = read_tracks(music_file )
	album = Album.new(album_title, album_artist, tracks, file_location)
	return album
end

end

MusicPlayerMain.new.show if __FILE__ == $0