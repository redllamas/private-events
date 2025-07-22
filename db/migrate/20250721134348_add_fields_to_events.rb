class AddFieldsToEvents < ActiveRecord::Migration[8.0]
  def up
    add_reference :events, :creator, null: true, foreign_key: { to_table: :users }

    say_with_time "Backfilling creator_id on existing events" do
      creator = User.first!
      Event.update_all(creator_id: creator.id)
    end

    # 3) now that all rows have a creator, make the column NOT NULL
    change_column_null :events, :creator_id, false
  end

  def down
    remove_reference :events, :creator,
                     foreign_key: { to_table: :users }
  end
end
