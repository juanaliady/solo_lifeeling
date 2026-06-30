## Business Rules

## Quest Status Logic

Pending:

* start_date > today

Active:

* start_date <= today
* not completed

Completed:

* manually completed by user

Expired:

* end_date < today
* not completed

Level Formula

Level 1:
0 XP

Level 2:
100 XP

Level 3:
300 XP

Level 4:
600 XP

Formula:
Level = floor(total_xp / 100) + 1


## Quest Add/Edit Screen
It must be same activity but use codition
if (there's id quest): Edit
else: create