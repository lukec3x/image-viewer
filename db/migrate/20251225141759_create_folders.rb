class CreateFolders < ActiveRecord::Migration[8.0]
  def change
    enable_extension 'pgcrypto' unless extension_enabled?('pgcrypto')

    create_table :folders, id: :uuid do |t|
      t.string :name
      t.boolean :active

      t.timestamps
    end
  end
end
