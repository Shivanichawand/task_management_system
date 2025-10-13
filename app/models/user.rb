class User < ApplicationRecord
  has_many :worklogs, dependent: :destroy

  def self.daily_summary(from_date = nil, to_date = nil)
    joins(:worklogs)
      .where(worklogs: { data: from_date..to_date })
      .group('users.id', 'worklogs.data')
      .select('users.name, worklogs.data, SUM(worklogs.time) AS total_hours')
  end
end



