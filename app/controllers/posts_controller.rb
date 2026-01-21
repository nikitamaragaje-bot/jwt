class PostsController < ApplicationController
    def create 
        @post = Post.create(post_params)
        if @post.save 
            render json: @post
        else
            render json: @post.errors.full_messages
        end
    end

    def index
        @posts = Post.all 
        render json: @posts
    end

    private 
    def post_params 
        params.require(:post).permit(:caption,:image_url,:body)
    end
end
