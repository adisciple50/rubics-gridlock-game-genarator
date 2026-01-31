# frozen_string_literal: true

require_relative "genarator/version"

module Rubics
  module Gridlock
    module Game
      module Genarator
        class Error < StandardError; end
        class Board
          attr_accessor :board
          def initialize
            @board = [[],[],[],[],[],[],[],[]]
            @board.map! do |row|
             row << [0,0,0,0,0,0,0,0]
             row.flatten!
            end
          end
          def print_board
            @board.each do |row|
              print row.to_s + "\n"
            end
          end
        end
        ##
        # white = card_one,card_two_card_three
        # green = green_four green_five
        # blue = blue_three,blue_four,blue_five
        # orange = orange_square - 2 x 2
        # red = red_square - 3 x 3
        class Shape
          attr_accessor :x,:y,:ypos,:xpos,:colour
          attr_reader :name,char,:card_piece
          def initialize(x,y,xpos,ypos,colour,char,name,card_piece)
            #grid reference can be coordinates or left to right like a book - row grid notation
            # all
            @x = x || 1 # height
            @y = y || 1 # width
            @xpos = xpos || 1 # from top left
            @ypos = ypos || 1 #from top left
            @colour = colour
            @char = char || ""
            @name = name || "undefined"
            @card_piece = card_piece || false
            # private
            @size = @x * @y
            @topleft = @xpos*@ypos
            # @bottomright = (@y * @x)+(@xpos*@ypos) # redundunt due to the following
            @checksum = (@xpos+@x)*(@ypos+@y)
            @horizontal_max_top_right = @x + @xpos
            @horizontal_max_bottom_right = @horizontal_max_top_right * @y #keep to one axis in the brackets
            @vertical_max_bottom_left = @topleft + @y
            @vertical_max_bottom_right = @vertical_max_bottom_left + @x
          end
        end
        alias_method :to_s, :name
        # white = card_one,card_two_card_three
        # 1x1 block on the game card
        def horizontal_fill_coordinates
          [range(@xpos,@xpos + @x - 1),range(@ypos,@ypos + @y - 1)]
          end
        def vertical_fill_coordinates
          [range(@ypos,@ypos + @y - 1),range(@xpos,@xpos + @x - 1)]
        end
      end
    end
  end
end
Rubics::Gridlock::Game::Genarator::Board.new.print_board