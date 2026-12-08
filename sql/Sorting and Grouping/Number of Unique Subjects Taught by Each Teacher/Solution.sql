select teacher_id,  count(distinct subject_id) as cnt from Teacher group by teacher_id;
-- postgres, mysql, sql server