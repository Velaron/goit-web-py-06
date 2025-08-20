DROP TABLE IF EXISTS grades;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS groups;
DROP TABLE IF EXISTS subjects;
DROP TABLE IF EXISTS teachers;

CREATE TABLE groups
(
    id   INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(30) NOT NULL
);

CREATE TABLE students
(
    id       INTEGER PRIMARY KEY AUTOINCREMENT,
    name     VARCHAR(30) NOT NULL,
    group_id INT         REFERENCES groups (id) ON DELETE SET NULL
);

CREATE TABLE teachers
(
    id   INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(30) NOT NULL
);

CREATE TABLE subjects
(
    id         INTEGER PRIMARY KEY AUTOINCREMENT,
    name       VARCHAR(30) NOT NULL,
    teacher_id INT         REFERENCES teachers (id) ON DELETE SET NULL
);

CREATE TABLE grades
(
    id         INTEGER PRIMARY KEY AUTOINCREMENT,
    student_id INT REFERENCES students (id) ON DELETE CASCADE,
    subject_id INT REFERENCES subjects (id) ON DELETE CASCADE,
    grade      TINYINT NOT NULL,
    date       DATE    NOT NULL
);