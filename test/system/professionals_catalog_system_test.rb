require "application_system_test_case"

class ProfessionalsCatalogSystemTest < ApplicationSystemTestCase
  test "visitar o catálogo na raiz exibe hero, faixa e profissionais" do
    visit root_path

    assert_selector "h1", text: /Um espaço para cuidar/
    assert_selector ".hero__selo__texto", text: "Psicologia online"
    assert_selector ".faixa-de-apoio__item", text: "Atendimento online"
    assert_selector ".faixa-de-apoio__item", text: "Espaço de escuta e respeito"
    assert_selector ".faixa-de-apoio__item", text: "Escolha seu horário"
    assert_selector ".cartao-profissional__nome", text: "Mariana Costa"
    assert_selector ".cartao-profissional__nome", text: "Rafael Almeida"
    assert_selector ".cartao-profissional__nome", text: "Beatriz Fernandes"
  end

  test "card exibe avatar circular, preço e tags" do
    visit root_path

    within ".cartao-profissional" do
      assert_selector ".cartao-profissional__avatar"
      assert_selector ".agenda__preco", text: /R\$ \d+ \/ sessão/
      assert_selector ".tag"
    end
  end

  test "filtro por nome atualiza a lista" do
    visit root_path

    fill_in "query", with: "Mariana"
    click_on "Buscar"

    assert_selector ".cartao-profissional__nome", text: "Mariana Costa"
    assert_no_selector ".cartao-profissional__nome", text: "Rafael Almeida"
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

  test "botões de horário livre têm data por extenso" do
    visit root_path

    assert_selector ".agenda__dia-label", text: /Ter|Qua|Qui/
    assert_selector ".agenda__slot", minimum: 1
  end

  test "link pular para o conteúdo está presente" do
    visit root_path

    assert_selector 'a[href="#conteudo-principal"]', text: "Pular para o conteúdo"
  end
end
