class YoutubeController < ApplicationController
  require_dependency 'google/apis/youtube_v3'
  require_dependency 'googleauth'
  require_dependency 'googleauth/stores/file_token_store'
  skip_before_action :verify_authenticity_token, only: [:upload]

  def authorize
    authorization_url = YoutubeAuthService.authorization_url
    puts "AUTH URL: #{authorization_url}"
    redirect_to authorization_url, allow_other_host: true
  end

  def callback
    authorization_code = params[:code]
    credentials = YoutubeAuthService.credentials_from_code(authorization_code)

    # Store the access token in Thread.current for the current request
    Thread.current[:access_token] = credentials.access_token
    puts 'YouTube authentication successful'
  end

  def upload
    # Fetch access token from Thread.current for the current request
    access_token = Thread.current[:access_token]
    
    return render json: { error: 'Not authenticated with YouTube' }, status: :unauthorized unless access_token

    video_file = params[:video]
    title = params[:title] || "Default Title"
    description = params[:description] || "Uploaded via API"

    unless video_file
      return render json: { error: 'No video file provided' }, status: :bad_request
    end

    # Setup the YouTube API service
    youtube_service = Google::Apis::YoutubeV3::YouTubeService.new
    youtube_service.authorization = access_token

    # Build the video object
    video = Google::Apis::YoutubeV3::Video.new(
      snippet: { title: title, description: description },
      status: { privacy_status: "public" }
    )

    # Upload the video
    begin
      result = youtube_service.insert_video(
        'snippet,status',
        video,
        upload_source: video_file.tempfile,
        content_type: video_file.content_type
      )

      render json: { message: 'Video uploaded successfully', video_id: result.id }, status: :ok
    rescue => e
      render json: { error: 'Upload failed', details: e.message }, status: :internal_server_error
    end
  end
end
