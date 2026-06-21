# CodeQuiz

## 📌 Project Overview

**CodeQuiz** is a web-based quiz platform where users can test their programming knowledge by attempting quizzes from different programming languages and technologies such as:

* Java
* Python
* C
* JavaScript
* SQL

The platform provides an interactive quiz experience with score tracking functionality. Users can manually set and view their quiz scores. This project focuses on frontend-backend integration and database connectivity using modern web technologies.

---

## 🚀 Tech Stack

### Frontend

* HTML
* CSS
* JavaScript

### Backend

* FastAPI (Python)

### Database

* MySQL

---

## 🌐 Deployment Details

* **Frontend:** Deployed on Netlify
* **Backend:** Deployed on Render
* **Database:** Hosted on freesqldatabase

---

## 🔗 Live Application

👉 Frontend URL:
`https://codequizweb.netlify.app/`

---

## ⚙️ Features

* Multiple programming language quizzes
* Interactive quiz interface
* Score submission and display
* Dynamic frontend-backend communication
* Database integration using MySQL
* Responsive web design

---

## 🔌 Architecture Overview

1. The frontend built with HTML, CSS, and JavaScript provides the quiz interface.
2. FastAPI handles backend APIs and quiz-related operations.
3. MySQL stores quiz and score-related data.
4. Railway hosts the database while Render hosts the backend services.
5. Netlify serves the frontend application.

---

## 🛠️ Setup Instructions (For Local Development)

### 1. Clone the Repository

```bash
git clone https://github.com/darshika1814/CodeQuiz
cd CodeQuiz
```

---

### 2. Backend Setup

```bash
cd backend
pip install -r requirements.txt
uvicorn main:app --reload
```

---

### 3. Database Configuration

* Configure your MySQL connection string in the backend project.
* Ensure database credentials are correctly added.

---

### 4. Frontend Setup

* Open the frontend files directly in the browser
  OR
* Use a Live Server extension in VS Code

---

### 5. Frontend Configuration

* Update the API endpoint variable in JavaScript files according to your backend server URL
  (Render deployment URL or localhost during development)

---

## 🔐 Environment Variables

Configure the following environment variables in the backend:

* `DATABASE_URL`
* `CORS_ORIGIN`

---

## 📄 Notes

* CORS is enabled in FastAPI for frontend-backend communication.
* Backend APIs are publicly hosted on Render.
* Railway is used for MySQL database hosting.

---

## 🚀 Future Enhancements

* User authentication and login system
* Quiz history and score tracking
* Timer-based quizzes
* Leaderboard and ranking system
* Admin panel for adding and managing quizzes
* Difficulty-level based questions
* Performance analytics for users

---
