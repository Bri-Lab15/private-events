class CreateEvents < ActiveRecord::Migration[7.0]
  def change
    create_table :events do |t|
      t.string :title
      t.text :description
      t.string :location
      t.datetime :date
      t.boolean :private, default: false

      # Correct foreign key: points to users table
      t.references :creator, null: false, foreign_key: { to_table: :users }

      t.timestamps
    end
  end
end
