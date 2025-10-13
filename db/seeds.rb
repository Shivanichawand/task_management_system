User.destroy_all
Worklog.destroy_all
ramesh = User.create(name: "Ramesh", preferred_working_hour_per_day: 7.5)
suresh = User.create(name: "Suresh", preferred_working_hour_per_day: 7.5)

Worklog.create!([ { user: ramesh, data: '2021-01-20', time: 7.5, note: 'Project 1 Work' }, 
	{ user: ramesh, data: '2021-01-20', time: 5.5, note: 'Project 2 Work' }, 
	{ user: ramesh, data: '2021-01-21', time: 2.5, note: 'Project 3 Work' }, 
	{ user: suresh, data: '2021-01-20', time: 4, note: 'Project 4 Work' },
	{ user: suresh, data: '2021-01-22', time: 3, note: 'Project 5 Work' }, 
	{ user: suresh, data: '2021-01-22', time: 4.5, note: 'Project 6 Work' }, ])

