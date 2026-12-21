SELECT student_id, exam_id, score
FROM(
    SELECT distinct student_id, exam_id, score, 
        row_number() over(partition by student_id Order By score DESC, exam_id ASC) as row_num
    FROM exam_results er
    ORDER by 4
)
where row_num = 1
ORDER BY 1 ASC;