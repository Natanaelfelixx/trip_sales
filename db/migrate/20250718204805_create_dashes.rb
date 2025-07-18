class CreateDashes < ActiveRecord::Migration[8.0]
  def change
    create_table :dashes do |t|
      t.timestamps
    end
  end
end
