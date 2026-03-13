class MessagesController < ApplicationController
  def create
    @chat = Chat.find(params[:chat_id])
    @message = @chat.messages.build(message_params)
    @message.role = "user"

    if @message.save
      @ruby_llm_chat = RubyLLM.chat(model: 'gpt-4o')

      # 1. Carrega o histórico (Memória)
      build_conversation_history

      # 2. Prepara as variáveis (Garante que categorias seja texto)
      cidade = @chat.title
      # Se category for array, junta com vírgula. Se for nil, vira string vazia.
      categorias = @chat.category.is_a?(Array) ? @chat.category.join(", ") : @chat.category.to_s

      # 3. Prompt com injeção de contexto
      instructions = <<~PROMPT
        You are a local expert from #{cidade}, specialized in finding "Lado B" spots.
        The user is visiting #{cidade} and is interested in: #{categorias}.

        GUIDELINES:
        - Suggest ONLY real and specific places located in #{cidade}.
        - Avoid generic advice like "search on social media".
        - Provide step-by-step instructions in bullet points, using Markdown.
        - Always respond in the same language the user is using.
      PROMPT

      # 4. Envia para a IA
      response = @ruby_llm_chat.with_instructions(instructions).ask(@message.content)

      # 5. Salva a resposta do assistente
      @chat.messages.create(role: "assistant", content: response.content)

      # 6. Atualização de título dinâmica
      if @chat.messages.where(role: "user").count == 1
        title_prompt = "Baseado nesta mensagem: '#{@message.content}' e na cidade '#{cidade}', sugira um título de 3 palavras. Retorne APENAS o título."
        generated_title = @ruby_llm_chat.ask(title_prompt).content
        @chat.update(title: generated_title.gsub(/["']/, ""))
      end

      redirect_to chat_path(@chat)
    else
      @message = Message.new
      render "chats/show", status: :unprocessable_entity
    end
  end

  private

  def build_conversation_history
    @chat.messages.where.not(id: @message.id).each do |msg|
      @ruby_llm_chat.add_message(msg)
    end
  end

  def message_params
    params.require(:message).permit(:content)
  end
end
