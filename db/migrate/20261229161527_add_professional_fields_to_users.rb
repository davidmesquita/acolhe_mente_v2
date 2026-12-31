class AddProfessionalFieldsToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :status, :string, default: "active", null: false
    add_column :users, :crp, :string
    add_column :users, :approaches, :text
    add_column :users, :bio, :text
  end
end
