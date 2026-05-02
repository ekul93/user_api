class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :firstname
      t.string :lastname
      t.integer :age
      t.string :occupation
      t.string :education_level
      t.text :address

      t.timestamps
    end
  end
end
