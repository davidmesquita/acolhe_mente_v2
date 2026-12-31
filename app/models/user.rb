class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy
  has_one_attached :photo

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  has_many :availabilities, foreign_key: :professional_id, dependent: :destroy
  has_many :appointments_as_professional, class_name: "Appointment",
                                        foreign_key: :professional_id, dependent: :destroy
  has_many :appointments_as_client, class_name: "Appointment",
                                    foreign_key: :client_id, dependent: :destroy

  enum :role, { patient: 0, professional: 1, admin: 2 }, default: :patient

  scope :professional, -> { where(role: :professional) }
  scope :active, -> { where(status: "active") }
end
