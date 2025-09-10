class CreateTweets < ActiveRecord::Migration[8.0]
  def change
    create_table :tweets do |t|
      t.string :place
      t.string :genre
      t.date :day
      t.text :comment

      t.timestamps
    end
  end
end
