class FixCategoryTypeForPostgres < ActiveRecord::Migration[8.1]
  def change
    # Remove a coluna antiga e cria uma nova com o tipo correto para Postgres
    remove_column :chats, :category
    add_column :chats, :category, :text, array: true, default: []
  end
end
