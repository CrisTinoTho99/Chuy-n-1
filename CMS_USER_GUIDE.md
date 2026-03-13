# CMS - Complete User Guide

## 🚀 Getting Started

### Prerequisites

- XAMPP running (Apache + MySQL)
- Database `cms` created with tables

### Running the Application

```bash
cd e:\BTCD1
mvn spring-boot:run
```

Application will start at `http://localhost:8080`

---

## 📋 Features

### 1. **Authentication** (Login/Register)

- **URL:** `http://localhost:8080/login`
- **Features:**
  - Register new account with username, email, password
  - Login with username and password
  - Form validation
  - Session management

#### Register Form Fields:

- Username (required, unique)
- Email (required, unique)
- Password (required, min 6 characters)
- Confirm Password (must match)

#### Login Form Fields:

- Username (or email)
- Password
- Remember Me (optional)

---

### 2. **Dashboard** (Edit Profile)

- **URL:** `http://localhost:8080/dashboard`
- **Features:**
  - View profile information
  - Edit personal details:
    - First Name
    - Last Name
    - Email
    - Phone Number
    - Description

---

### 3. **Add Content** (Create New Posts)

- **Location:** Dashboard → ✍️ Add Content
- **Fields:**
  - Title (required)
  - Brief/Summary (required)
  - Full Content (required)
  - Sort Order (optional, default 0)

---

### 4. **View Content** (My Posts)

- **Location:** Dashboard → 📝 View Content
- **Features:**
  - List all your published content
  - Each post shows:
    - Title
    - Brief description
    - Edit button
    - Delete button

---

### 5. **Search Content** (Ajax Search)

- **Location:** Dashboard → 🔍 Search Content
- **Features:**
  - Real-time search using Ajax
  - Search by title keywords
  - Instant results without page reload
  - Shows title, brief, and author ID

---

### 6. **Logout**

- **Location:** User menu (top-right) → Logout
- **Features:**
  - Clears user session
  - Redirects to login page

---

## 🧪 API Endpoints

### Authentication

#### Login

```
POST /api/auth/login
Content-Type: application/json

{
  "username": "admin",
  "password": "123456"
}
```

#### Register

```
POST /api/auth/register
Content-Type: application/json

{
  "username": "john_doe",
  "email": "john@example.com",
  "password": "password123",
  "confirmPassword": "password123"
}
```

#### Get Current User

```
GET /api/auth/current
```

#### Logout

```
GET /api/auth/logout
```

---

### Content Management

#### Add Content

```
POST /api/contents
Content-Type: application/json

{
  "title": "My Article",
  "brief": "Short summary",
  "content": "Full content here...",
  "authorId": 1,
  "sort": 0
}
```

#### Get My Content

```
GET /api/contents/author/{userId}
```

#### Search Content

```
GET /api/contents/search?title=keyword
```

#### Delete Content

```
DELETE /api/contents/{contentId}
```

#### Update Content

```
PUT /api/contents/{contentId}
Content-Type: application/json

{
  "title": "Updated Title",
  "brief": "Updated brief",
  "content": "Updated content"
}
```

---

### Profile Management

#### Update Member Profile

```
PUT /api/members/{userId}
Content-Type: application/json

{
  "firstname": "John",
  "lastname": "Doe",
  "email": "john@example.com",
  "phone": "0123456789",
  "description": "Web Developer"
}
```

---

## 🧪 Testing with Postman

### Test Login

1. Open Postman
2. Create new request:
   - Method: POST
   - URL: `http://localhost:8080/api/auth/login`
   - Body (raw JSON):
   ```json
   {
     "username": "admin",
     "password": "123456"
   }
   ```
3. Send and check response

### Test Add Content

1. After login, create POST request:
   - URL: `http://localhost:8080/api/contents`
   - Body:
   ```json
   {
     "title": "Test Post",
     "brief": "This is a test",
     "content": "Full content here",
     "authorId": 1,
     "sort": 0
   }
   ```

---

## 📝 Sample Test Users

From the database initialization:

- **Admin Account**
  - Username: `admin`
  - Email: `admin@gmail.com`
  - Password: `123456`

- **Regular User**
  - Username: `user1`
  - Email: `user1@gmail.com`
  - Password: `123456`

---

## 🔐 Security Notes

- Passwords are stored in plain text (for demo purposes only!)
- In production, use password hashing (BCrypt)
- Use HTTPS
- Implement CSRF tokens
- Add role-based access control

---

## 🐛 Troubleshooting

### "Cannot connect to database"

- Check if XAMPP is running
- Verify MySQL is running
- Check if `cms` database exists

### "Login fails"

- Verify credentials are correct
- Check if user exists in database
- Check application logs

### "Content not showing"

- Ensure you're logged in
- Check if content was created successfully
- Verify authorId matches current user ID

---

## 📚 File Structure

```
src/main/
├── java/com/example/
│   ├── entity/
│   │   ├── Member.java
│   │   └── Content.java
│   ├── repository/
│   │   ├── MemberRepository.java
│   │   └── ContentRepository.java
│   ├── service/
│   │   ├── AuthService.java
│   │   ├── MemberService.java
│   │   └── ContentService.java
│   └── controller/
│       ├── AuthController.java
│       ├── MemberController.java
│       ├── ContentController.java
│       └── HelloController.java
├── resources/
│   ├── application.properties
│   └── templates/
│       ├── loginlogout.jsp (Login/Register)
│       └── edit.jsp (Dashboard)
```

---

## 🎯 Next Steps

- Add edit functionality for existing posts
- Implement password hashing
- Add comments functionality
- Add user follow/friend system
- Add notification system
- Implement pagination for content lists
