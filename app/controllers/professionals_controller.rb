class ProfessionalsController < ApplicationController
  allow_unauthenticated_access only: %i[index show]

  def index
    @professionals = Professional.active.includes(photo_attachment: :blob, availabilities: [], appointments_as_professional: [])

    if params[:query].present?
      @professionals = @professionals.where("lower(users.name) LIKE lower(?)", "%#{params[:query]}%")
    end

    if params[:approach].present?
      @professionals = @professionals.where("lower(users.approaches) LIKE lower(?)", "%#{params[:approach]}%")
    end

    @total = @professionals.count
  end

  def profissionais_ficticios
    [
      {
        id: "mariana-costa",
        nome: "Mariana Costa",
        crp: "06/123456",
        foto: "portrait-1.webp",
        abordagem: "Terapia Cognitivo-Comportamental",
        descricao: "Acolhimento voltado para ansiedade e autoestima, com escuta ativa e estratégias práticas para o dia a dia.",
        temas: ["Ansiedade", "Autoestima"],
        preco: "R$ 150 / sessão",
        sobre: "Psicóloga clínica com formação em TCC. Atendo jovens e adultos em processos de autoconhecimento, gestão de ansiedade e fortalecimento da autoestima.",
        dias: [
          { label: "Ter, 30/12", slots: [{ label: "09:00" }, { label: "09:30" }, { label: "10:00" }, { label: "10:30" }] },
          { label: "Qua, 31/12", slots: [{ label: "14:00" }, { label: "14:30" }, { label: "15:00" }] },
          { label: "Qui, 01/01", slots: [] }
        ]
      },
      {
        id: "rafael-almeida",
        nome: "Rafael Almeida",
        crp: "06/789012",
        foto: "portrait-2.webp",
        abordagem: "Psicanálise",
        descricao: "Acolhimento psicanalítico para estresse e dificuldades de relacionamento, com foco na fala livre e na escuta.",
        temas: ["Estresse", "Relacionamentos"],
        preco: "R$ 180 / sessão",
        sobre: "Psicanalista com atendimento voltado para adultos. Trabalho com escuta flutuante, sonhos e elaboração de conflitos internos.",
        dias: [
          { label: "Ter, 30/12", slots: [{ label: "10:00" }, { label: "11:00" }, { label: "16:00" }] },
          { label: "Qua, 31/12", slots: [{ label: "09:00" }, { label: "09:30" }, { label: "10:00" }] },
          { label: "Qui, 01/01", slots: [{ label: "14:00" }] }
        ]
      },
      {
        id: "beatriz-fernandes",
        nome: "Beatriz Fernandes",
        crp: "06/345678",
        foto: "portrait-3.webp",
        abordagem: "Terapia Humanista",
        descricao: "Acolhimento humanista para autoconhecimento e luto, com respeito ao tempo e à experiência de cada pessoa.",
        temas: ["Autoconhecimento", "Luto"],
        preco: "R$ 160 / sessão",
        sobre: "Psicóloga humanista. Acredito na capacidade de cada pessoa de encontrar seus próprios caminhos com apoio e acolhimento.",
        dias: [
          { label: "Ter, 30/12", slots: [{ label: "09:00" }, { label: "10:00" }, { label: "11:00" }] },
          { label: "Qua, 31/12", slots: [{ label: "15:00" }, { label: "15:30" }, { label: "16:00" }] },
          { label: "Qui, 01/01", slots: [] }
        ]
      }
    ]
  end
  helper_method :profissionais_ficticios

  def show
    @professional = Professional.active.find(params[:id])
    @free_hours = @professional.free_hours
    @days = @free_hours.keys
  end
end
