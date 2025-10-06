# 🚀 Knovator Flutter Particle Task: Post List with BLoC, Persistence & Background Sync

This Flutter mobile application was developed for the **Knovator Assessment Task**.  
It displays a list of posts fetched from a public API with **BLoC state management**, **local persistence**, and a **cache-first background sync strategy**.

---

## ✨ Features

### 🔗 API Integration  
Fetches post data from:  
[`https://jsonplaceholder.typicode.com/posts`](https://jsonplaceholder.typicode.com/posts)

### ⚙️ State Management (BLoC Pattern)  
- Implements **BLoC (Business Logic Component)** for clean and scalable state management.  
- Handles `FetchPostsEvent` and `MarkPostAsReadEvent`.  
- Emits `PostLoading`, `PostLoaded`, and `PostError` states to drive the UI.

### 💾 Local Data Persistence  
- Uses **Shared Preferences** to store the list of posts and their `isRead` status.  
- Maintains persistence even after the app is closed.

### 🔁 Cache-First Synchronization (Core Logic)
1. Instantly loads cached local data on app launch.  
2. Fetches fresh API data in the background.  
3. Merges new data with the cached version while preserving the `isRead` flag.  
4. Updates the UI with the refreshed post list.

### ✅ Mark as Read  
- Tapping a post marks it as “read”.  
- Changes background color from **light yellow** (unread) to **white** (read).

### 📄 Detail Screen  
- Displays full post details fetched from:  
  [`https://jsonplaceholder.typicode.com/posts/{id}`](https://jsonplaceholder.typicode.com/posts/{id})

### ⚠️ Error & Loading Handling  
- Displays loading indicators and user-friendly error messages for failed network calls.

---

## 🧱 Architecture & Design

The app follows a **Layered Architecture** using the **Repository Pattern** for modularity, testability, and clean separation of concerns.

### 🧠 BLoC Pattern (State Management)
**PostBloc** handles the app’s core business logic.

- **Events:** User actions like fetching posts or marking them as read.  
- **States:** Loading, loaded, and error states for smooth UI transitions.  
- **Purpose:** Keeps widgets declarative and reactive, improving readability and maintainability.

### 🗂️ Repository Pattern (Core Logic & Persistence)

| Component | Role | Logic Implemented |
|------------|------|-------------------|
| **PostRepository** | Data Coordinator | Implements a cache-first strategy. Loads local data instantly, fetches fresh API data, merges `isRead` flags, and updates storage. |
| **ApiService** | Network Handler | Handles HTTP requests and throws exceptions for failed responses. |
| **LocalStorageService** | Local Data Handler | Manages serialization and storage of post data using shared preferences. |

---

## 📦 Dependencies Used

| Library | Purpose |
|----------|----------|
| **flutter_bloc** | State management using the BLoC pattern. |
| **equatable** | Simplifies equality comparisons for BLoC states/events. |
| **http** | Handles network requests to the JSONPlaceholder API. |
| **shared_preferences** | Provides key-value local data storage. |

---

## ⚙️ Setup & Installation

### 🧰 Prerequisites
- Install **Flutter SDK** (latest stable version).  
- Make sure your Android/iOS setup is ready by running:  
  ```bash
  flutter doctor
