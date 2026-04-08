class AddStatusToNewsletters < ActiveRecord::Migration[6.0]
  def change
    add_column :newsletters, :status, :integer
  end
end
