class CreateTestResults < ActiveRecord::Migration[8.0]
  def change
    create_table :test_results do |t|
      t.string :user_name
      t.integer :score
      t.decimal :percentage

      t.timestamps
    end
  end
end
