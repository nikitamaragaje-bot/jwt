class UsersController < ApplicationController
    #skip_before_action :authenticate
    before_action :find_user, only: %i[show update destroy]
    
    def index
        render json: {users: User.all.map(&:as_json)}
    end

    def show
        render json: @user
    end

    def create
        @user = User.new(user_params)
        if @user.save
            render json: @user.as_json
        else
            render json: @user.errors.full_messages
        end
    end

    def update 
        if @user.update(user_params)
            render json:@user
        else
            render json: @user.errors.full_messages
        end
    end

    def destroy
        @user.destroy
        render json:{message: "user deleted successfully"}
    end

    private 

    def find_user
        @user = User.find(params[:id])
    end

    def user_params
        params.require(:user).permit(:email,:password,:first_name,:last_name,:username)
    end
end