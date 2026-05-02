class User < ApplicationRecord
  validates :firstname, :lastname, :occupation, :education_level, :address, presence: true
  validates :age, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
end
