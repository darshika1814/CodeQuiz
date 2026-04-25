from sqlalchemy import Column, Integer, String, ForeignKey, Boolean, DateTime
from sqlalchemy.orm import relationship
from sqlalchemy.sql import func
from app.database import Base


class QuestionBank(Base):
    __tablename__ = "question_bank"

    id = Column(Integer, primary_key=True, index=True)
    question = Column(String(500))
    options = Column(String(1000))   # JSON string: '["opt1","opt2","opt3","opt4"]'
    answer = Column(String(255))
    language = Column(String(100), index=True)  # e.g. "python", "javascript"
    created_at = Column(DateTime(timezone=True), server_default=func.now())


class User(Base):
    __tablename__ = "users"

    id = Column(Integer, primary_key=True, index=True)
    name = Column(String(100))
    created_at = Column(DateTime(timezone=True), server_default=func.now())

    quizzes = relationship("Quiz", back_populates="user")


class Quiz(Base):
    __tablename__ = "quiz"

    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, ForeignKey("users.id"))
    language = Column(String(100))   # which language this quiz is for
    score = Column(Integer, default=0)
    total = Column(Integer, default=0)
    created_at = Column(DateTime(timezone=True), server_default=func.now())

    user = relationship("User", back_populates="quizzes")
    answers = relationship("QuizAnswer", back_populates="quiz")


class QuizAnswer(Base):
    __tablename__ = "quiz_answers"

    id = Column(Integer, primary_key=True, index=True)
    quiz_id = Column(Integer, ForeignKey("quiz.id"))
    question_id = Column(Integer, ForeignKey("question_bank.id"))
    user_answer = Column(String(255))
    is_correct = Column(Boolean, default=False)

    quiz = relationship("Quiz", back_populates="answers")
    question = relationship("QuestionBank")
