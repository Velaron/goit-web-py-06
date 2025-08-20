SELECT DISTINCT subj.name
FROM subjects subj
         JOIN grades g ON g.subject_id = subj.id
WHERE g.student_id = ?
  AND subj.teacher_id = ?;