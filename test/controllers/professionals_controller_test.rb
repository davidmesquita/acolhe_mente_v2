require "test_helper"

class ProfessionalsControllerTest < ActionDispatch::IntegrationTest
  test "root aponta para o catálogo de profissionais" do
    get root_path

    assert_response :success
    assert_select "h1", /Um espaço para cuidar/
    assert_select ".hero__selo__texto", "Psicologia online"
    assert_select ".marca__wordmark", "entre."
  end

  test "index exibe hero, faixa de apoio e seção de profissionais" do
    get professionals_path

    assert_response :success
    assert_select ".hero"
    assert_select ".faixa-de-apoio"
    assert_select ".titulo-de-pagina__h1", "Encontre seu profissional"
    assert_select ".titulo-de-pagina__sobretitulo", "CATÁLOGO DE PROFISSIONAIS"
  end

  test "index exibe os três profissionais fictícios com nome, CRP e abordagem" do
    get professionals_path

    assert_select ".cartao-profissional__nome", "Mariana Costa"
    assert_select ".cartao-profissional__nome", "Rafael Almeida"
    assert_select ".cartao-profissional__nome", "Beatriz Fernandes"
    assert_select ".cartao-profissional__meta", /CRP 06\/\d{6}/
    assert_select ".cartao-profissional__abordagem", "Terapia Cognitivo-Comportamental"
    assert_select ".cartao-profissional__abordagem", "Psicanálise"
    assert_select ".cartao-profissional__abordagem", "Terapia Humanista"
  end

  test "index exibe preço por sessão e tags de temas" do
    get professionals_path

    assert_select ".agenda__preco", "R$ 150 / sessão"
    assert_select ".tag", "Ansiedade"
    assert_select ".tag", "Autoestima"
  end

  test "index filtra por nome" do
    get professionals_path, params: { query: "Mariana" }

    assert_select ".cartao-profissional__nome", "Mariana Costa"
    assert_select ".cartao-profissional__nome", { count: 0, text: "Rafael Almeida" }
  end

  test "index filtra por abordagem" do
    get professionals_path, params: { approach: "Psicanálise" }

    assert_select ".cartao-profissional__nome", "Rafael Almeida"
    assert_select ".cartao-profissional__nome", { count: 0, text: "Mariana Costa" }
  end

  test "index atualiza apenas a lista via Turbo Frame" do
    get professionals_path, params: { query: "Mariana" }, headers: { "Turbo-Frame" => "professionals" }

    assert_response :success
    assert_select "turbo-frame#professionals"
    assert_select ".cartao-profissional__nome", "Mariana Costa"
  end

  test "index anuncia estado de carregamento para leitores de tela" do
    get professionals_path

    assert_select "#professionals-loading[aria-live=polite]"
  end

  test "index exibe contador de resultados" do
    get professionals_path

    assert_select ".contador-resultados", /3 profissionais/
  end

  test "index exibe mensagem acolhedora quando o catálogo está vazio" do
    get professionals_path, params: { query: "Nome Inexistente Xyz" }

    assert_select ".alert", /Ainda não há profissionais disponíveis/
  end

  test "layout inclui cabeçalho com marca e rodapé com aviso de protótipo" do
    get root_path

    assert_select ".cabecalho"
    assert_select ".marca__wordmark", "entre."
    assert_select ".rodape__aviso", /Protótipo com dados fictícios/
    assert_select 'a[href="#conteudo-principal"]', "Pular para o conteúdo"
  end
end
