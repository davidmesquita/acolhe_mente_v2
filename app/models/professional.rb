class Professional < User
  default_scope { where(role: :professional) }

  # Retorna os horários livres (HH:MM) para cada um dos próximos 3 dias,
  # descontando os blocos já ocupados por consultas.
  def free_hours(from: Date.current)
    (0..2).each_with_object({}) do |offset, result|
      day = from + offset.days
      result[day] = free_hours_on(day)
    end
  end

  private

  def free_hours_on(day)
    slots = availability_slots_for(day)
    booked = booked_ranges_on(day)

    slots.reject do |slot|
      booked.any? { |range| range.begin <= slot && slot < range.end }
    end
  end

  def availability_slots_for(day)
    availabilities_for(day).flat_map do |a|
      time = day.to_time.change(hour: a.start_time.hour, min: a.start_time.min)
      end_time = day.to_time.change(hour: a.end_time.hour, min: a.end_time.min)
      slots = []
      while time < end_time
        slots << time
        time = time + 30.minutes
      end
      slots
    end
  end

  def availabilities_for(day)
    availabilities.where(recurring: true).where(weekday: day.wday)
                  .or(availabilities.where(recurring: false).where(date: day))
  end

  def booked_ranges_on(day)
    appointments_as_professional.where(starts_at: day.beginning_of_day..day.end_of_day)
                                .pluck(:starts_at, :ends_at)
                                .map { |s, e| (s.to_time..e.to_time) }
  end
end
