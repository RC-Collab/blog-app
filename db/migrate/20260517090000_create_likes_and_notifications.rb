class CreateLikesAndNotifications < ActiveRecord::Migration[8.1]
  def change
    create_table :likes do |t|
      t.references :user, null: false, foreign_key: true
      t.references :post, null: false, foreign_key: true

      t.timestamps
    end

    add_index :likes, [:user_id, :post_id], unique: true

    create_table :notifications do |t|
      t.references :recipient, null: false, foreign_key: { to_table: :users }
      t.references :actor, null: false, foreign_key: { to_table: :users }
      t.references :post, null: false, foreign_key: true
      t.references :comment, foreign_key: true
      t.string :action, null: false
      t.datetime :read_at

      t.timestamps
    end
  end
end
