class CreateItems < ActiveRecord::Migration[7.0]
  def change
    create_table :items do |t|
      t.references :list, null: false, foreign_key: true
      t.string :title
      t.text :description
      t.boolean :done, default: false, null: false

      t.timestamps
    end
  end
end
