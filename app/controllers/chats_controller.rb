class ChatsController < ApplicationController
  before_action :authenticate_user!

  def index
    @chats = current_user.chats.order(created_at: :desc)
  end

  def new
    @chat = Chat.new
  end

  def create
    # 1. Limpamos os valores vazios do array de categorias que o HTML envia
    if params[:chat] && params[:chat][:category].is_a?(Array)
      params[:chat][:category].reject!(&:blank?)
    end

    @chat = current_user.chats.build(chat_params)

    # 2. Definimos um título padrão se estiver em branco
    @chat.title = "Nova Exploração" if @chat.title.blank?

    # 3. Chamamos a IA para normalizar o título ANTES de salvar
    begin
      @ruby_llm_chat = RubyLLM.chat(model: 'gpt-4o')
      prompt_titulo = "O usuário quer um roteiro para: '#{@chat.title}'.
                       Se for sigla (RJ, SP) ou apelido, use o nome oficial.
                       Retorne APENAS o nome da cidade."

      response = @ruby_llm_chat.ask(prompt_titulo)
      @chat.title = response.content.strip
    rescue => e
      logger.error "Erro ao normalizar título: #{e.message}"
      # Se a IA falhar, ele segue com o título original que o usuário digitou
    end

    # 4. Salva tudo de uma vez (Título oficial + Categorias)
    if @chat.save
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
    # Mantemos a permissão para o array
    params.require(:chat).permit(:title, category: [])
  end
end
