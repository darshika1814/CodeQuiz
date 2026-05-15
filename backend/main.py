from fastapi import FastAPI, Depends, HTTPException
from sqlalchemy.orm import Session
from app.database import engine, Base, get_db
from app import models, schemas, crud
from fastapi.middleware.cors import CORSMiddleware

app = FastAPI(title="QuizWeb API")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://127.0.0.1:5500", "http://localhost:3000"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Create all tables on startup
Base.metadata.create_all(bind=engine)


# ── Health ────────────────────────────────────────────────

@app.get("/")
def health():
    return {"status": "Server is up"}


# ── Questions ─────────────────────────────────────────────

@app.post("/questions/", response_model=schemas.QuestionOut)
def create_question(question: schemas.QuestionCreate, db: Session = Depends(get_db)):
    return crud.create_question(db, question)


@app.get("/questions/", response_model=list[schemas.QuestionOut])
def list_questions(language: str | None = None, db: Session = Depends(get_db)):
    """List all questions, optionally filtered by language."""
    if language:
        return crud.get_questions_by_language(db, language)
    return db.query(models.QuestionBank).all()


@app.get("/languages/")
def get_languages(db: Session = Depends(get_db)):
    """Get all languages that have questions available."""
    return {"languages": crud.get_available_languages(db)}


# ── Quiz ──────────────────────────────────────────────────

@app.post("/quiz/start", response_model=schemas.QuizOut)
def start_quiz(quiz: schemas.QuizCreate, db: Session = Depends(get_db)):
    """
    Start a new quiz. Returns a quiz ID + the questions to display.
    The correct answers are NOT included — they're checked on submission.
    """

    available = crud.get_questions_by_language(db, quiz.language)
    if not available:
        raise HTTPException(
            status_code=404,
            detail=f"No questions found for language: {quiz.language}"
        )

    db_quiz, questions = crud.create_quiz(db, quiz)

    return {
        "id": db_quiz.id,
        "language": db_quiz.language,
        "questions": questions,
    }


@app.post("/quiz/submit", response_model=schemas.QuizResult)
def submit_quiz(submission: schemas.QuizSubmit, db: Session = Depends(get_db)):
    """Submit answers for a quiz. Returns score and per-question breakdown."""
    result = crud.submit_quiz(db, submission)
    if not result:
        raise HTTPException(status_code=404, detail="Quiz not found")
    return result


@app.get("/quiz/{quiz_id}/result", response_model=schemas.QuizResult)
def get_quiz_result(quiz_id: int, db: Session = Depends(get_db)):
    """Retrieve the result of a completed quiz."""
    result = crud.get_quiz_result(db, quiz_id)
    if not result:
        raise HTTPException(status_code=404, detail="Quiz not found")
    return result
