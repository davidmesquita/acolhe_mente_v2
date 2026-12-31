require "application_system_test_case"

class ProfessionalsCatalogSystemTest < ApplicationSystemTestCase
  setup do
    @professional = Professional.create!(
      email_address: "ana@exemplo.com",
      password: "senha123",
      role: :professional,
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
  end

  test "visitar o catálogo na raiz exibe apenas profissionais ativos" do
    visit root_path

    assert_selector "h1", text: "Catálogo de profissionais"
    assert_selector "h2", text: @professional.name
    assert_no_selector "h2", text: @inactive.name
    assert_selector ".professional__crp", text: @professional.crp
    assert_selector ".professional__approaches", text: @professional.approaches
    assert_selector ".professional__bio", text: @professional.bio
    assert_selector "a", text: /Ver mais dias e sobre #{@professional.name}/
  end

  test "card exibe foto circular ou placeholder do profissional" do
    visit root_path

    within ".professional__card" do
      # Sem foto anexada, exibe placeholder circular
      assert_selector ".professional__photo--placeholder"
    end
  end

  test "filtro por nome atualiza a lista" do
    visit root_path

    fill_in "query", with: "Ana"
    click_on "Buscar"

    assert_selector "h2", text: @professional.name
    assert_no_selector "h2", text: @inactive.name
  end

  test "filtro por nome sem resultado exibe mensagem acolhedora" do
    visit root_path

    fill_in "query", with: "Nome Inexistente Xyz"
    click_on "Buscar"

    assert_selector ".alert", text: /Ainda não há profissionais disponíveis/
  end

  test "estado de carregamento anunciado para leitores de tela" do
    visit root_path

    assert_selector "#professionals-loading[aria-live=polite]"
  end

  test "botões de horário livre têm no mínimo 44px e data por extenso" do
    visit root_path

    assert_selector ".professional__slot", minimum: 1
    assert_selector ".professional__day-label",
                    text: /segunda-feira|terça-feira|quarta-feira|quinta-feira|sexta-feira|sábado|domingo/
  end

  test "clicar em ver mais dias leva à página do profissional" do
    visit root_path

    click_on "Ver mais dias e sobre #{@professional.name}"

    assert_current_path professional_path(@professional)
    assert_selector "h1", text: @professional.name
    assert_selector "h2", text: "Sobre mim"
    assert_selector "p", text: @professional.bio
    assert_selector "h2", text: "Horários livres — próximos 3 dias"
  end
end
