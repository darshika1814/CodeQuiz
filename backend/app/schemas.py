from pydantic import BaseModel
from typing import List, Optional
from datetime import datetime


# ── Question ──────────────────────────────────────────────
class QuestionCreate(BaseModel):
    question: str
    options: str        # JSON string e.g. '["A","B","C","D"]'
    answer: str
    language: str       # e.g. "python", "javascript", "sql"


class QuestionOut(BaseModel):
    id: int
    question: str
    options: str
    language: str
    # NOTE: 'answer' is intentionally excluded so it isn't sent to the frontend mid-quiz

    class Config:
        from_attributes = True


# ── User ──────────────────────────────────────────────────
class UserCreate(BaseModel):
    name: str


class UserOut(BaseModel):
    id: int
    name: str
    created_at: datetime

    class Config:
        from_attributes = True


# ── Quiz ──────────────────────────────────────────────────
class QuizCreate(BaseModel):
    user_id: int
    language: str           # Start a quiz for a specific language
    num_questions: int = 10  # How many questions to serve (default 10)


class QuizOut(BaseModel):
    id: int
    user_id: int
    language: str
    questions: List[QuestionOut]  # The questions to answer

    class Config:
        from_attributes = True


# ── Answer Submission ─────────────────────────────────────
class AnswerItem(BaseModel):
    question_id: int
    user_answer: str


class QuizSubmit(BaseModel):
    quiz_id: int
    answers: List[AnswerItem]


# ── Results ───────────────────────────────────────────────
class AnswerResult(BaseModel):
    question_id: int
    question: str
    user_answer: str
    correct_answer: str
    is_correct: bool

    class Config:
        from_attributes = True


class QuizResult(BaseModel):
    quiz_id: int
    user_id: int
    language: str
    score: int
    total: int
    percentage: float
    answers: List[AnswerResult]

    class Config:
        from_attributes = True
