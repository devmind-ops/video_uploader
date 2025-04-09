Rails.application.routes.draw do
  get '/youtube/authorize', to: 'youtube#authorize'
  get '/oauth2callback', to: 'youtube#callback'
  post '/youtube/upload', to: 'youtube#upload'
end