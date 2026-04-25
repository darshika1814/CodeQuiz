import random
from sqlalchemy.orm import Session
from app import models, schemas
 
 
# ── Questions ─────────────────────────────────────────────
 
def create_question(db: Session, question: schemas.QuestionCreate):
    db_question = models.QuestionBank(**question.dict())
    db.add(db_question)
    db.commit()
    db.refresh(db_question)
    return db_question
 
 
def get_questions_by_language(db: Session, language: str):
    """Return all questions for a given language."""
    return db.query(models.QuestionBank).filter(
        models.QuestionBank.language == language
    ).all()
 
 
def get_random_questions(db: Session, language: str, count: int):
    """Return `count` random questions for a language."""
    all_qs = get_questions_by_language(db, language)
    count = min(count, len(all_qs))   # can't serve more than we have
    return random.sample(all_qs, count)
 
 
def get_available_languages(db: Session):
    """Return a list of languages that have questions in the bank."""
    rows = db.query(models.QuestionBank.language).distinct().all()
    return [r[0] for r in rows]
 
 
# ── Users ─────────────────────────────────────────────────
 
def create_user(db: Session, user: schemas.UserCreate):
    db_user = models.User(**user.dict())
    db.add(db_user)
    db.commit()
    db.refresh(db_user)
    return db_user
 
 
def get_user(db: Session, user_id: int):
    return db.query(models.User).filter(models.User.id == user_id).first()
 
 
# ── Quiz ──────────────────────────────────────────────────
 
def create_quiz(db: Session, quiz: schemas.QuizCreate):
    """Create a quiz session and return it along with random questions."""
    questions = get_random_questions(db, quiz.language, quiz.num_questions)
 
    db_quiz = models.Quiz(
        user_id=quiz.user_id,
        language=quiz.language,
        total=len(questions),
    )
    db.add(db_quiz)
    db.commit()
    db.refresh(db_quiz)
 
    return db_quiz, questions
 
 
def submit_quiz(db: Session, submission: schemas.QuizSubmit):
    """Grade answers, persist results, update quiz score, return result data."""
    quiz = db.query(models.Quiz).filter(models.Quiz.id == submission.quiz_id).first()
    if not quiz:
        return None
 
    score = 0
    answer_results = []
 
    for item in submission.answers:
        question = db.query(models.QuestionBank).filter(
            models.QuestionBank.id == item.question_id
        ).first()
        if not question:
            continue
 
        is_correct = item.user_answer.strip().lower() == question.answer.strip().lower()
        if is_correct:
            score += 1
 
        db_answer = models.QuizAnswer(
            quiz_id=quiz.id,
            question_id=question.id,
            user_answer=item.user_answer,
            is_correct=is_correct,
        )
        db.add(db_answer)
 
        answer_results.append({
            "question_id": question.id,
            "question": question.question,
            "user_answer": item.user_answer,
            "correct_answer": question.answer,
            "is_correct": is_correct,
        })
 
    quiz.score = score
    db.commit()
    db.refresh(quiz)
 
    return {
        "quiz_id": quiz.id,
        "user_id": quiz.user_id,
        "language": quiz.language,
        "score": score,
        "total": quiz.total,
        "percentage": round((score / quiz.total) * 100, 1) if quiz.total else 0,
        "answers": answer_results,
    }
 
 
def get_quiz_result(db: Session, quiz_id: int):
    """Fetch a previously completed quiz result."""
    quiz = db.query(models.Quiz).filter(models.Quiz.id == quiz_id).first()
    if not quiz:
        return None
 
    answers = db.query(models.QuizAnswer).filter(
        models.QuizAnswer.quiz_id == quiz_id
    ).all()
 
    answer_results = []
    for a in answers:
        question = db.query(models.QuestionBank).filter(
            models.QuestionBank.id == a.question_id
        ).first()
        answer_results.append({
            "question_id": a.question_id,
            "question": question.question if question else "",
            "user_answer": a.user_answer,
            "correct_answer": question.answer if question else "",
            "is_correct": a.is_correct,
        })
 
    return {
        "quiz_id": quiz.id,
        "user_id": quiz.user_id,
        "language": quiz.language,
        "score": quiz.score,
        "total": quiz.total,
        "percentage": round((quiz.score / quiz.total) * 100, 1) if quiz.total else 0,
        "answers": answer_results,
    }
 
 
def get_user_history(db: Session, user_id: int):
    """Get all past quizzes for a user."""
    return db.query(models.Quiz).filter(
        models.Quiz.user_id == user_id
    ).order_by(models.Quiz.created_at.desc()).all()
 