class CreatePrivateMessageUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :private_message_users do |t|
      t.references :private_message, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
