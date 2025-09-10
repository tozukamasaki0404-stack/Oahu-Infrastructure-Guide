class AddFacilityToTweets < ActiveRecord::Migration[8.0]
  def change
    add_column :tweets, :facility, :string
  end
end
