class User < ApplicationRecord

	has_many :worklogs, dependent: :destroy

	def self.daily_summary(from_date = nil, to_date = nil)
		joins(:worklogs).where(worklogs: {date: from_date..to_date}).group('users.id', 'worklogs.date')
			.select('users.name', 'worklogs.date,  SUM(worklogs.hours ) as total_hours') 
	end
end



