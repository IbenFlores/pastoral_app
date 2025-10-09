class CreateHelpCenters < ActiveRecord::Migration[8.0]
  def change
    create_table :help_centers do |t|
      t.string :name
      t.string :address
      t.string :phone
      t.string :religious_association
      t.text :opening_hours
      t.text :help_types
      t.string :contact_name
      t.text :description
      t.float :latitude
      t.float :longitude

      t.timestamps
    end
  end
end
