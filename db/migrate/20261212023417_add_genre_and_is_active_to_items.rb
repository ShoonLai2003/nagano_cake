class AddGenreAndIsActiveToItems < ActiveRecord::Migration[8.1]
  def change
    add_reference :items, :genre, null: false, foreign_key: true
    add_column :items, :is_active, :boolean, null: false, default: true
  end
end
