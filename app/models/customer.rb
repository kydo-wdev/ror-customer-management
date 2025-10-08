
class Customer < ApplicationRecord
	validates :first_name, :last_name, :phone_number, presence: true
	validates :date_of_birth, presence: true
	validate :date_of_birth_must_be_valid

	private
	def date_of_birth_must_be_valid
		if date_of_birth.present? && !date_of_birth.is_a?(Date)
			errors.add(:date_of_birth, "must be a valid date")
		end
	end
end
