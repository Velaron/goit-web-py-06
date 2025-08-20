SELECT s.name,
       g.grade,
       g.date
FROM grades g
         JOIN students s ON s.id = g.student_id
WHERE s.group_id = ?
  AND g.subject_id = ?
  AND g.date = (SELECT MAX(g2.date)
                   FROM grades g2
                            JOIN students s2 ON s2.id = g2.student_id
                   WHERE s2.group_id = s.group_id
                     AND g2.subject_id = g.subject_id)
ORDER BY s.name;