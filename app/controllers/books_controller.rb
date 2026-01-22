class BooksController < ApplicationController
    def create
        @book = Book.new(book_params)
        if @book.save
            render json: @book
        else
            render json: @book.errors.full_messages
        end
    end

    private 
    def book_params
        params.require(:book).permit(:name,:pages,:author_id)
    end
end
