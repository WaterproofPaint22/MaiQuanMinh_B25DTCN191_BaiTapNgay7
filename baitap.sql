select * from students
where dateOfBirth > (select dateOfBirth from students where id = 1
);

select s.fullName, s.id as studentId, e.score
from students s
join enrollments e on s.id = e.studentId
join courses c on e.courseId = c.id
where c.courseName = 'Tiếng Anh Giao Tiếp' and e.score = (select max(e2.score) from enrollments e2 join courses c2 on e2.courseId = c2.id where c2.courseName = 'Tiếng Anh Giao Tiếp');

select * from students s
where not exists (select 1 from enrollments e where e.studentId = s.id);

delete from enrollments 
where courseId = (select id from courses where courseName = 'Triết học');

delete from courses 
where courseName = 'Triết học';