class ChangeUserNameColumn < ActiveRecord::Migration[8.1]
  def change
    rename_column :users, :name, :username
    add_index :users, :username, unique: true
  end
end
