class Author < ApplicationRecord
    has_many :books, before_add: :check_limit

    private
    
    def check_limit(_book)
        if books.count >=5
            errors.add(:base, "cannot add more than 5 books for this author")
            throw(:abort)
        end
    end
end
