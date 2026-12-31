require "test_helper"

class ProfessionalsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @active = Professional.create!(
      email_address: "ana@exemplo.com",
      password: "senha123",
      role: :professional,
      status: "active",
      name: "Ana Silva",
      crp: "CRP 01/1234",
      approaches: "Terapia cognitivo-comportamental",
      bio: "Psicóloga especializada em ansiedade."
    )
    @inactive = Professional.create!(
      email_address: "bia@exemplo.com",
      password: "senha123",
      role: :professional,
      status: "inactive",
      name: "Bia Oliveira",
      crp: "CRP 01/5678",
      approaches: "Psicanálise",
      bio: "Psicóloga clínica."
    )
    @patient = User.create!(
      email_address: "cli@exemplo.com",
      password: "senha123",
      role: :patient,
      status: "active"
    )
  end

  test "root aponta para o catálogo de profissionais" do
    get root_path
    assert_response :success
    assert_select "h1", "Catálogo de profissionais"
  end

  test "index lista apenas profissionais ativos" do
    get professionals_path

    assert_response :success
    assert_select "h2", @active.name
    assert_select "h2", { count: 0, text: @inactive.name }
  end

  test "index exibe foto, CRP, abordagens e apresentação do profissional" do
    get professionals_path

    assert_select ".professional__crp", /CRP 01\/1234/
    assert_select ".professional__approaches", /Terapia cognitivo-comportamental/
    assert_select ".professional__bio", /Psicóloga especializada em ansiedade/
  end

  test "index filtra por nome" do
    get professionals_path, params: { query: "Ana" }

    assert_select "h2", @active.name
    assert_select "h2", { count: 0, text: @inactive.name }
  end

  test "index filtra por abordagem" do
    get professionals_path, params: { approach: "Psicanálise" }

    assert_select "h2", { count: 0, text: @active.name }
    # @inactive não aparece por estar inativo, mesmo batendo a abordagem
    assert_select "h2", { count: 0, text: @inactive.name }
  end

  test "index atualiza apenas a lista via Turbo Frame" do
    get professionals_path, params: { query: "Ana" }, headers: { "Turbo-Frame" => "professionals" }

    assert_response :success
    assert_select "turbo-frame#professionals"
  end

  test "index anuncia estado de carregamento para leitores de tela" do
    get professionals_path

    assert_select "#professionals-loading[aria-live=polite]"
  end

  test "index exibe mensagem acolhedora quando o catálogo está vazio" do
    User.professional.destroy_all

    get professionals_path

    assert_select ".alert", /Ainda não há profissionais disponíveis/
  end

  test "show exibe agenda expandida e sobre mim" do
    get professional_path(@active)

    assert_response :success
    assert_select "h1", @active.name
    assert_select "h2", "Sobre mim"
    assert_select "p", /Psicóloga especializada em ansiedade/
    assert_select "h2", "Horários livres — próximos 3 dias"
  end

  test "show exibe apenas profissionais ativos" do
    get professional_path(@inactive)

    assert_response :not_found
  end
end
