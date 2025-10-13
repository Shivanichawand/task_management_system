class CreateWorklogs < ActiveRecord::Migration[8.0]
  def change
    create_table :worklogs do |t|
      t.references :user, null: false, foreign_key: true
      t.date :data
      t.decimal :time
      t.string :note

      t.timestamps
    end
  end
end
