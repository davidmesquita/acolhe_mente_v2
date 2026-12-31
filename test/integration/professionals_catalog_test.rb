require "test_helper"

class ProfessionalsCatalogTest < ActionDispatch::IntegrationTest
  setup do
    @professional = Professional.create!(
      email_address: "ana@exemplo.com",
      password: "senha123",
      status: "active",
      name: "Ana Silva",
      crp: "CRP 01/1234",
      approaches: "Terapia cognitivo-comportamental",
      bio: "Psicóloga especializada em ansiedade."
    )

    @professional.availabilities.create!(
      weekday: Date.current.wday,
      start_time: "09:00",
      end_time: "12:00",
      recurring: true
    )
  end

  test "visitar o catálogo na raiz" do
    get root_path

    assert_response :success
    assert_select "h1", "Catálogo de profissionais"
    assert_select ".professional__card", 1
    assert_select "a[href=?]", professional_path(@professional), text: /Ver mais dias e sobre/
  end

  test "card exibe botões de horário livre do dia com data por extenso" do
    get root_path

    assert_select ".professional__day-label", /segunda-feira|terça-feira|quarta-feira|quinta-feira|sexta-feira|sábado|domingo/
    assert_select ".professional__slot", { minimum: 1 }
  end

  test "filtrar por nome recarrega apenas o frame do catálogo" do
    get professionals_path, params: { query: @professional.name }, headers: { "Turbo-Frame" => "professionals" }

    assert_response :success
    assert_select "turbo-frame#professionals" do
      assert_select "h2", @professional.name
    end
  end

  test "filtrar por nome que não corresponde exibe catálogo vazio" do
    get professionals_path, params: { query: "Nome Inexistente Xyz" }

    assert_select ".alert", /Ainda não há profissionais disponíveis/
  end
end
