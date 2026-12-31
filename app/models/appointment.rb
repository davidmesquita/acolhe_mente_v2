class Appointment < ApplicationRecord
  belongs_to :professional, class_name: "User"
  belongs_to :client, class_name: "User"

  validates :starts_at, :ends_at, presence: true
  validate :ends_after_starts

  private

  def ends_after_starts
    return unless starts_at && ends_at && ends_at <= starts_at

    errors.add(:ends_at, "deve ser após o início")
  end
end
