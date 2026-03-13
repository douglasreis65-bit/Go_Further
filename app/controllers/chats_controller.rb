class ChatsController < ApplicationController
  before_action :authenticate_user!

  def index
    @chats = current_user.chats.order(created_at: :desc)
  end

  def new
    @chat = Chat.new
  end

  def create
    @chat = current_user.chats.build(chat_params)
    @chat.title = "Nova Exploração" if @chat.title.blank?

    begin
      @ruby_llm_chat = RubyLLM.chat(model: 'gpt-4o')

      # 1. Normalização do Título pela IA
      prompt_titulo = "O usuário quer um roteiro para: '#{@chat.title}'. Se for sigla (RJ, SP) ou apelido, use o nome oficial. Retorne APENAS o nome da cidade."
      response_titulo = @ruby_llm_chat.ask(prompt_titulo)
      nome_cidade = response_titulo.content.strip
      @chat.title = nome_cidade

      # 2. Busca de Recomendações no Banco de Dados (Seeds)
      # Buscamos ignorando maiúsculas/minúsculas para evitar erros
      curadoria = Recommendation.where("LOWER(city) = ?", nome_cidade.downcase)

      contexto_local = ""
      if curadoria.any?
        contexto_local = "Para a cidade de #{nome_cidade}, use OBRIGATORIAMENTE estas sugestões curadas do nosso banco de dados, pois são locais autênticos e não são franquias: "
        contexto_local += curadoria.map { |r| "#{r.name} (#{r.category}): #{r.description}" }.join("; ")
      end

      # 3. Gerar a primeira resposta da IA com o contexto do Seed
      prompt_roteiro = "O usuário solicitou um roteiro para #{nome_cidade}. #{contexto_local} Com base nisso (e em seus conhecimentos se a cidade não estiver na lista acima), crie um roteiro inicial curto, animado e com dicas 'fora do comum'. Não sugira franquias."
      response_roteiro = @ruby_llm_chat.ask(prompt_roteiro)

      # 4. Salva o Chat e a primeira mensagem da IA
      if @chat.save
        @chat.messages.create(role: "assistant", content: response_roteiro.content)
        redirect_to chat_path(@chat)
      else
        render :new, status: :unprocessable_entity
      end

    rescue => e
      logger.error "Erro no fluxo do Chat: #{e.message}"
      if @chat.save
        redirect_to chat_path(@chat)
      else
        render :new, status: :unprocessable_entity
      end
    end
  end

  def show
    @chat = current_user.chats.find(params[:id])
    @message = Message.new
  end

  def destroy
    @chat = current_user.chats.find(params[:id])
    @chat.destroy
    redirect_to chats_path, notice: "Roteiro excluído com sucesso!", status: :see_other
  end

  private

  def chat_params
    # Removido :category pois você excluiu o campo
    params.require(:chat).permit(:title)
  end
end
