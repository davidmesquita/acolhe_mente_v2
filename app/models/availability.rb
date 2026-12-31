class Availability < ApplicationRecord
  belongs_to :professional, class_name: "User"

  validates :start_time, :end_time, presence: true
  validate :end_after_start
  validate :weekday_or_date_present

  private

  def end_after_start
    return unless start_time && end_time && end_time <= start_time

    errors.add(:end_time, "deve ser após o início")
  end

  def weekday_or_date_present
    return if weekday.present? || date.present?

    errors.add(:base, "informe o dia da semana ou uma data específica")
  end
end
