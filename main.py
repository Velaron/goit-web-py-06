import sqlite3
import random

from faker import Faker
from faker.providers import BaseProvider

fake = Faker("en_US")


class GroupProvider(BaseProvider):
    def group_name(self) -> str:
        return random.choice(["Group A", "Group B", "Group C"])


class SubjectProvider(BaseProvider):
    def subject_name(self) -> str:
        return random.choice(
            ["Math", "Physics", "Chemistry", "History", "Programming", "English", "Biology", "Philosophy"]
        )


fake.add_provider(GroupProvider)
fake.add_provider(SubjectProvider)

with sqlite3.connect("db.sqlite") as conn:
    cur = conn.cursor()

    with open("create_db.sql", "r") as f:
        cur.executescript(f.read())

    num_groups = 3
    for g in [fake.unique.group_name() for _ in range(num_groups)]:
        cur.execute("INSERT INTO groups (name) VALUES (?)", (g,))

    num_teachers = random.randint(3, 5)
    for t in [fake.name() for _ in range(num_teachers)]:
        cur.execute("INSERT INTO teachers (name) VALUES (?)", (t,))

    num_subjects = random.randint(5, 8)
    for s in [fake.unique.subject_name() for _ in range(num_subjects)]:
        teacher_id = random.randint(1, num_teachers)
        cur.execute("INSERT INTO subjects (name, teacher_id) VALUES (?, ?)", (s, teacher_id))

    num_students = random.randint(30, 50)
    for _ in range(num_students):
        group_id = random.randint(1, num_groups)
        cur.execute("INSERT INTO students (name, group_id) VALUES (?, ?)", (fake.name(), group_id))

    for student_id in range(1, num_students + 1):
        for subject_id in range(1, num_subjects + 1):
            for _ in range(random.randint(1, 20)):
                grade = random.randint(1, 12)
                date = fake.date_time_between(start_date="-1y", end_date="now").date()
                cur.execute(
                    "INSERT INTO grades (student_id, subject_id, grade, date) VALUES (?, ?, ?, ?)",
                    (student_id, subject_id, grade, date)
                )

    conn.commit()
