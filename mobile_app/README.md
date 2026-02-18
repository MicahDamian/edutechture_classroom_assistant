
---

## Design Patterns

### 1. MVC (Model-View-Controller) - Backend
- **Model**: `models/lesson.js` - Data structure for lessons
- **View**: API responses in JSON format
- **Controller**: `controllers/lessonController.js` - Handles business logic

### 2. Repository Pattern - Backend
- `routes/lessons.js` acts as a data access layer
- Separates API routes from business logic in controllers

### 3. Provider Pattern - Frontend (Flutter)
- `providers/lesson_provider.dart` - State management using Provider package
- Manages lesson creation state and notifies UI of changes
- Decouples business logic from UI

### 4. Service Layer Pattern - Frontend
- `services/lesson_service.dart` - Handles all HTTP communication with backend
- Abstracts API calls from UI components
- Manages platform-specific networking (iOS vs Android)

### 5. Singleton Pattern
- Backend: Express app instance in `server.js`
- Frontend: Single service instance for API communication

### 6. Dependency Injection
- Flutter: Providers inject services into screens
- Backend: Middleware and controllers receive dependencies

### 7. Error Handling Pattern
- Backend: Centralized error handler middleware
- Frontend: Try-catch blocks with user-friendly error messages
- Platform detection for connection error recovery

---

## Technology Stack

| Component | Technology |
|-----------|-----------|
| Backend | Node.js, Express.js |
| Frontend | Flutter, Dart |
| State Management | Provider |
| HTTP Client | http package |
| Configuration | Environment variables (.env) |
| Platform Support | iOS (Xcode), Android (Gradle) |

---

## Getting Started

### Backend Setup

1. Navigate to the backend directory:
   ```bash
   cd backend

2. Install dependencies:
    npm install

3. Create a .env file with required environment variables:
    PORT=3000
    NODE_ENV=development

4. Start the server:
    npm start

The backend server will run on http://localhost:3000

Frontend Setup
1. Navigate to the mobile app directory:
    cd mobile_app

2. Get Flutter dependencies:
    flutter pub get

3. Run the app on iOS simulator:
    flutter run

Git Ignore Rules
The project uses the following .gitignore configuration:

# Node
backend/node_modules/
backend/.env

# Flutter
.dart_tool/
build/
ios/Pods/
android/.gradle/

# Misc
.env

API Endpoints
POST /generate-lesson
Generates an AI-powered lesson plan based on the provided parameters.

Request Body:
{
  "subject": "Mathematics",
  "classLevel": "Grade 10",
  "topic": "Quadratic Equations"
}

Response:
{
  "lessonPlan": "..."
}

Architecture Overview
The application follows a layered architecture:

Presentation Layer: Flutter screens and UI components
Business Logic Layer: Providers and controllers
Service Layer: API communication and data handling
Data Layer: Models and database configuration
This separation ensures maintainability, testability, and scalability.

Contributing
To contribute to this project:

Create a feature branch
Commit your changes
Push to the branch
Create a pull request
License
This project is licensed under the MIT License.

