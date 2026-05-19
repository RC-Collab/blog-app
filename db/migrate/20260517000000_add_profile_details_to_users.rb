class AddProfileDetailsToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :name, :string
    add_column :users, :address, :text
    add_column :users, :contact_number, :string
    add_column :users, :gender, :string
    add_column :users, :bio, :text
  end
end
