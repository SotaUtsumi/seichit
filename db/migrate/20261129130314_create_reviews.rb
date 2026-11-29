class CreateReviews < ActiveRecord::Migration[8.0]
  def change
    create_table :reviews do |t|
      t.references :user, null: false, foreign_key: true
      t.references :spot, null: false, foreign_key: true
      t.string :title, null: false
      t.text :body, null: false
      t.date :visited_date
      t.timestamps
    end
  end
end
