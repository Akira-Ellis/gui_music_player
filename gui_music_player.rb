require 'rubygems'
require 'gosu'

TOP_COLOR = Gosu::Color.new(0xFF1EB1FA)
BOTTOM_COLOR = Gosu::Color.new(0xFF1D4DB5)
FONT = Gosu::Font.new(20)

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
		@selected_album = nil
		@pos_x = 600
	end

  # Put in your code here to load albums and tracks

  # Draws the artwork on the screen for all the albums

  def draw_albums albums

	artwork1 = Gosu::Image.new(@albums[2].file_location)
	artwork1.draw(32,32,ZOrder::PLAYER,0.25,0.25)
	artwork2 = Gosu::Image.new(@albums[0].file_location)
	artwork2.draw(300,32,ZOrder::PLAYER,0.3748,0.3748)
	artwork3 = Gosu::Image.new(@albums[1].file_location)
	artwork3.draw(32,300,ZOrder::PLAYER,0.56637,0.56637)
	artwork4 = Gosu::Image.new(@albums[3].file_location)
	artwork4.draw(300,300,ZOrder::PLAYER,0.125,0.125)
  end

  # Detects if a 'mouse sensitive' area has been clicked on
  # i.e either an album or a track. returns true or false

  def area_clicked(leftX, topY, rightX, bottomY)
     # complete this code
	if rightX > mouse_x && leftX < mouse_x && topY < mouse_y  && bottomY > mouse_y
	 return true
	end
	return false
  end

 
  # Takes a String title and an Integer ypos
  # You may want to use the following:
  def display_track(title, ypos)
  	@track_font.draw(title, TrackLeftX, ypos, ZOrder::PLAYER, 1.0, 1.0, Gosu::Color::BLACK)
  end


  # Takes a track index and an Album and plays the Track from the Album

  def playTrack(track, album)
	@is_playing = true
	@playing_track = track
	if @song != nil
		puts "tale thar"
		@song.stop
	end
	@song = Gosu::Song.new(album.tracks[track].location)
	@song.play(false)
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
		unless @is_playing
		draw_background
		unless @selected_album==nil
			count = @albums[@selected_album].tracks.count
			@displayed_tracks_count = count
			i = 0
		
			pos_y = 32;	
			while i < count
				FONT.draw_text(@albums[@selected_album].tracks[i].name, @pos_x, pos_y, ZOrder::UI)
				pos_y += 30
				i += 1
			end
		end
		if @is_playing 
			FONT.draw_text("Now Playing: " + @albums[@selected_album].tracks[@playing_track].name, 600, 700, ZOrder::UI)
		end
		draw_albums(@albums)
		end
	end

 	def needs_cursor?; true; end

	# If the button area (rectangle) has been clicked on change the background color
	# also store the mouse_x and mouse_y attributes that we 'inherit' from Gosu
	# you will learn about inheritance in the OOP unit - for now just accept that
	# these are available and filled with the latest x and y locations of the mouse click.

	def button_down(id)
		case id
	    when Gosu::MsLeft
			@mouse_x = mouse_x
			@mouse_y = mouse_y
			if area_clicked(32, 32, 288, 288)
				@selected_album = 2
				puts "top left"
			else
				if area_clicked(32, 300, 288, 556)
					@selected_album = 1
					puts "bottom left"
				else
					if area_clicked(300, 32, 556, 288)
						@selected_album = 0
						puts"top right"
					else 
						if area_clicked(300, 300, 556, 556)
							@selected_album = 3
							puts "bottom right"
						else
							i = 0
							pos_y = 32
							x = 1000
							while i < @displayed_tracks_count
								if area_clicked(@pos_x, pos_y, x, pos_y + 30)
									puts "playing: " + @albums[@selected_album].tracks[i].name
									playTrack(i, @albums[@selected_album])
									break;
								end
								i += 1
								pos_y += 30
							end
						end
					end
				end
			end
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