require 'google/apis/youtube_v3'
require 'googleauth'
require 'googleauth/stores/redis_token_store'

CLIENT_ID = ENV['GOOGLE_CLIENT_ID']
CLIENT_SECRET = ENV['GOOGLE_CLIENT_SECRET']
REDIRECT_URI = 'http://localhost:3000/oauth2callback'

YOUTUBE_API = Google::Apis::YoutubeV3::YouTubeService.new
YOUTUBE_API.client_options.application_name = 'VideoUploader'
