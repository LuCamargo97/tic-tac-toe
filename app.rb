# frozen_string_literal: true

require 'sinatra'
require 'zeitwerk'

# rubocop:disable Layout/LineLength
SESSION_SECRET = '33ad1c97fd678d67f6ae8dc3d0817e3c1618d0b45091ceb0091bcba034fc90fae9d40af64d419540d89dcdfd84d13b369780c7a6dab83f58359d345c98147b00'
# rubocop:enable Layout/LineLength

loader = Zeitwerk::Loader.new
loader.push_dir("#{__dir__}/models")
loader.push_dir("#{__dir__}/lib")
loader.setup

enable :sessions
set :session_secret, SESSION_SECRET

get '/play' do
  game = session[:game]

  row = params[:row].to_i
  col = params[:col].to_i

  session[:last_result] = game.play_turn(row, col)

  session[:game] = game
  redirect '/'
end

get '/' do
  session[:game] ||= Game.new
  @game = session[:game]

  @grid = @game.grid
  @current_player = @game.current_player
  @result = session[:last_result]

  erb :index
end

get '/reset' do
  session.clear
  redirect '/'
end
