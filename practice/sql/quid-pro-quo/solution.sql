select distinct cr.repo_name,cr.reviewer,c2.reviewer
from code_reviews cr
inner join code_reviews c2
on cr.repo_name = c2.repo_name
and cr.reviewer < c2.reviewer
