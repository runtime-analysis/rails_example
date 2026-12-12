class BooksController < ApplicationController
  def show
    render html: BookCard.new(Book.find(params[:id])).call.html_safe
  end
end
