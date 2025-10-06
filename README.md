Knovator Flutter Particle Task: Post List with BLoC, Persistence, and Background Sync
This project is a Flutter mobile application developed for the Knovator assessment task. It displays a list of posts fetched from a public API, implementing robust state management, local data persistence, and a critical cache-first, background synchronization strategy.

Key Requirements Implemented
The application successfully implements the following core features as per the task requirements:

API Integration: Fetches post data from https://jsonplaceholder.typicode.com/posts.

State Management: Utilizes the BLoC (Business Logic Component) pattern to manage application state.

Local Persistence: Uses shared_preferences to store the list of posts, including their "read" status.

Cache-First Synchronization (Core Logic):

The app immediately displays data from local storage on launch (if available).

It then simultaneously fetches fresh data from the API in the background.

The local data is merged with the fresh API data to preserve the user's isRead status before updating the UI.

Mark as Read: Clicking a list item updates its local status and changes its background color from light yellow to white.

Detail Screen: Navigates to a detail screen to fetch and display the post's full body using the separate endpoint: https://jsonplaceholder.typicode.com/posts/{id}.

Error and Loading Handling: Implements clear loading indicators and displays meaningful error messages for network failures.

🚀 Architecture and Design Choices (Evaluation: 50%)
The project follows a Layered Architecture and the Repository Pattern for maximum reusability, testability, and separation of concerns.

1. The BLoC Pattern (State Management - 25%)
The PostBloc is the centerpiece of the business logic.

Events: User actions (e.g., FetchPostsEvent, MarkPostAsReadEvent) are sent to the BLoC.

States: The UI listens to three main states: PostLoading, PostLoaded, and PostError.

Purpose: By using BLoC, the UI widgets are kept purely declarative, reacting only to the stream of states emitted by the PostBloc, fulfilling the requirement for proper structure and state management.

2. The Repository Pattern (Core Logic & Persistence - 45%)
The PostRepository is the application's single source of truth for post data.

Component

Role

Logic Implemented

PostRepository

Coordinator & Data Merge

Implements the cache-first strategy using a Stream. It first yields the local data for instant loading, then fetches API data, merges the API data with local isRead flags, saves the merged list, and yields the final fresh list.

ApiService

External Accessor (Network)

Handles all http calls (list and detail fetch) and throws custom exceptions for non-200 status codes (e.g., 404, 403).

LocalStorageService

External Accessor (Local)

Handles serialization and deserialization of the list of PostModel objects using shared_preferences.

📦 Third-Party Libraries Used
Library

Version

Purpose

flutter_bloc

^8.1.5

Official package for implementing the BLoC pattern.

equatable

^2.0.5

Simplifies BLoC events and states by overriding the == operator, reducing boilerplate code and preventing unnecessary UI rebuilds.

http

^1.2.1

Standard package for making network requests to the JSONPlaceholder API.

shared_preferences

^2.2.3

Used for key-value local data persistence, specifically to store and retrieve the list of posts and their isRead status.

🛠️ Setup and Execution Instructions
Prerequisites
Flutter SDK: Ensure Flutter (latest stable channel) is installed.

Android/iOS Setup: Ensure your development environment is correctly configured (flutter doctor).

1. Clone the Repository
git clone [https://github.com/vanshikanimwal-dev/knovatortask.git](https://github.com/vanshikanimwal-dev/knovatortask.git)
cd knovator_task

2. Install Dependencies
Fetch all the required packages defined in pubspec.yaml:

flutter pub get

3. Run the Application
You can run the application on a connected device or emulator:

flutter run

4. Building the Release APK (Submission Requirement)
To generate the final, optimized APK file required for submission:

flutter build apk --release

The compiled APK will be found at: build/app/outputs/flutter-apk/app-release.apk
