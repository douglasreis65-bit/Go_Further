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

    if @chat.save
      # Precisamos instanciar a IA aqui para normalizar o título
      begin
        @ruby_llm_chat = RubyLLM.chat(model: 'gpt-4o')

        prompt_titulo = "O usuário quer um roteiro para: '#{@chat.title}'.
                         Se isso for uma sigla (como RJ, SP, NY) ou apelido,
                         substitua pelo nome oficial e elegante da cidade.
                         Retorne APENAS o nome da cidade, sem pontos ou aspas."

        response = @ruby_llm_chat.ask(prompt_titulo)
        nome_oficial = response.content.strip
        @chat.update(title: nome_oficial)
      rescue => e
        logger.error "Erro ao normalizar título: #{e.message}"
      end

      redirect_to chat_path(@chat)
    else
      render :new, status: :unprocessable_entity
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
    # CRITICAL: Adicionado category: [] para aceitar os checkboxes
    params.require(:chat).permit(:title, category: [])
  end
end
