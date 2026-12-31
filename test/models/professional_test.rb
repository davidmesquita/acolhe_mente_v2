require "test_helper"

class ProfessionalTest < ActiveSupport::TestCase
  setup do
    @professional = Professional.create!(
      email_address: "ana@exemplo.com",
      password: "senha123",
      status: "active",
      crp: "CRP 01/1234",
      approaches: "Terapia cognitivo-comportamental",
      bio: "Psicóloga especializada em ansiedade."
    )
  end

  test "free_hours returns slots for the next 3 days" do
    from = Date.new(2026, 12, 29) # terça-feira
    result = @professional.free_hours(from: from)

    assert_equal 3, result.keys.size
    assert result.keys.include?(from)
    assert result.values.all? { |slots| slots.is_a?(Array) }
  end

  test "free_hours discounts booked appointments" do
    from = Date.new(2026, 12, 29) # terça-feira (wday = 2)

    @professional.availabilities.create!(
      weekday: 2, start_time: "09:00", end_time: "12:00", recurring: true
    )

    @professional.appointments_as_professional.create!(
      client: User.create!(email_address: "cli@exemplo.com", password: "senha123", role: :patient),
      starts_at: Time.zone.local(2026, 12, 29, 10, 0),
      ends_at: Time.zone.local(2026, 12, 29, 10, 30)
    )

    slots = @professional.free_hours(from: from)[from]
    times = slots.map { |s| s.strftime("%H:%M") }

    debugger.pry

    assert_includes times, "09:00"
    assert_includes times, "09:30"
    refute_includes times, "10:00"
    assert_includes times, "10:30"
  end

  test "free_hours uses non-recurring availability for a specific date" do
    from = Date.new(2026, 12, 30) # quarta-feira (wday = 3)

    @professional.availabilities.create!(
      date: from, start_time: "14:00", end_time: "16:00", recurring: false
    )

    slots = @professional.free_hours(from: from)[from]
    times = slots.map { |s| s.strftime("%H:%M") }

    assert_includes times, "14:00"
    assert_includes times, "15:30"
    refute_includes times, "16:00"
  end
end
