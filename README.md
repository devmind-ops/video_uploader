# YouTube Video Upload Feature - Testing Instructions

Follow the steps below to test the YouTube video upload functionality.

## Step 1: Clone the Repository

Clone the repository to your local machine:

```bash
git clone git@github.com:yourusername/video_uploader.git
cd video_uploader

Step 2: Install Dependencies
-Install the required gems:
    bundle install

Step 3: Set Up Google OAuth Credentials
- Go to the Google Developers Console.

- Create a new project and enable the YouTube Data API v3.

- Create OAuth 2.0 credentials and download the JSON file with your client ID and client secret.

- Update the config/initializers/youtube_oauth.rb file with your client ID and client secret:


Step 4: Authenticate with Google
- Open the following URL in your browser to begin the OAuth authentication:

- http://localhost:3000/youtube/authorize

- Log in to your Google account and grant access for the app to upload videos to YouTube.

- After successful authentication, you will be redirected back to the app, and your access token will be saved.



Step 5: Upload a Video to YouTube
- Make sure you have a .mp4 video file ready for upload.

- Send a POST request to the following URL using Postman or cURL:

- POST http://localhost:3000/youtube/upload

In the form-data body of the request, include:

- video: Choose the .mp4 video file you want to upload.

- title: (Optional) The title of the video.

- description: (Optional) The description of the video.

Check the response: You should receive a success message with the video ID:

json
{
  "message": "Video uploaded successfully",
  "video_id": "abcdef12345"
}


Step 6: View the Uploaded Video
- Once the video is uploaded, you can view it on YouTube using the video ID returned in the response:

https://www.youtube.com/watch?v=abcdef12345