print("🔥 test_db file is running")

from backend.database import engine

try:
    with engine.connect() as conn:
        print("✅ Database connection successful")
except Exception as e:
    print("❌ Database connection failed")
    print(e)
