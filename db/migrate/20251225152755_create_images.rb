class CreateImages < ActiveRecord::Migration[8.0]
  def change
    create_table :images do |t|
      t.string :title
      t.boolean :active
      t.references :folder, null: false, foreign_key: true

      t.timestamps
    end
  end
end
