class ChangeCategoryTypeInChats < ActiveRecord::Migration[8.1]
  def change
    change_column :chats, :category, :text, array: true, default: [], using: "(string_to_array(category, ','))"
  end
end
