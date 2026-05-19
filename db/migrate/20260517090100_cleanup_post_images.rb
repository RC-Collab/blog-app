class CleanupPostImages < ActiveRecord::Migration[8.1]
  def change
    remove_column :post_images, :image, :string if column_exists?(:post_images, :image)
  end
end
