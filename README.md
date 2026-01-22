## Project Title
Jolly Podcast App

## Project Overview
A Flutter mobile application that allows users to log in and view a list of podcasts with their titles and thumbnails, fetched from a REST API.


# Steps to Run the Project
1. Clone the repository:
   git clone https://github.com/Akinolasodiq/jolly-podcast.git

2. Navigate to the project directory:
   cd jolly-podcast

3. Install dependencies:
   flutter pub get

4. Run the app:
   flutter run


## State Management
This project uses Flutter's built-in setState for state management, as the app is relatively small and the state requirements are minimal.


## Assumptions Made
- The login API returns a valid authentication response on successful login.
- The podcast list endpoint provides podcast title and thumbnail fields.
- While testing the API using Swagger and Postman, the "latest episode" data was not returned, so it was not displayed in the app.


## Improvements With More Time
- Implement a more robust state management solution such as Provider or Riverpod.
- Improve error handling and loading states.
- Display latest podcast episodes once the API issue is resolved.
- Add unit and widget tests.
- Improve UI animations and responsiveness.
