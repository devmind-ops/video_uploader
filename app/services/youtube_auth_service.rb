class YoutubeAuthService
    CLIENT_ID = ENV['GOOGLE_CLIENT_ID']
    CLIENT_SECRET = ENV['GOOGLE_CLIENT_SECRET']
    REDIRECT_URI = ENV['GOOGLE_REDIRECT_URI'] || 'http://localhost:3000/oauth2callback'
    YOUTUBE_UPLOAD_SCOPE = 'https://www.googleapis.com/auth/youtube.upload'
  
    def self.authorization_url
      client_id = Google::Auth::ClientId.new(CLIENT_ID, CLIENT_SECRET)
      token_store = Google::Auth::Stores::FileTokenStore.new(file: "tokens.yaml")
      authorizer = Google::Auth::UserAuthorizer.new(client_id, YOUTUBE_UPLOAD_SCOPE, token_store)
  
      authorizer.get_authorization_url(base_url: REDIRECT_URI, access_type: 'offline', prompt: 'consent')
    end
  
    def self.credentials_from_code(authorization_code)
      client_id = Google::Auth::ClientId.new(CLIENT_ID, CLIENT_SECRET)
      token_store = Google::Auth::Stores::FileTokenStore.new(file: "tokens.yaml")
      authorizer = Google::Auth::UserAuthorizer.new(client_id, YOUTUBE_UPLOAD_SCOPE, token_store)
  
      authorizer.get_and_store_credentials_from_code(user_id: 'default', code: authorization_code, base_url: REDIRECT_URI)
    end
end
  