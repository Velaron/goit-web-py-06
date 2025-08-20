SELECT s.name, t.name AS teacher, ROUND(AVG(g.grade), 2) AS avg_grade
FROM grades g
         JOIN students s ON g.student_id = s.id
         JOIN subjects subj ON g.subject_id = subj.id
         JOIN teachers t ON subj.teacher_id = t.id
WHERE s.id = ?
  AND t.id = ?
GROUP BY s.name, t.name;