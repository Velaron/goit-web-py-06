SELECT t.name, ROUND(AVG(g.grade), 2) AS avg_grade
FROM teachers t
         JOIN subjects subj ON subj.teacher_id = t.id
         JOIN grades g ON g.subject_id = subj.id
WHERE t.id = ?
GROUP BY t.id;