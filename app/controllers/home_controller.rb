class HomeController < ApplicationController
  def index
    if user_signed_in?
      redirect_to posts_path
    else
      render html: "<h1>Instagram Clone</h1><p>Добро пожаловать!</p><a href='/users/sign_in'>Войти</a> | <a href='/users/sign_up'>Регистрация</a>".html_safe
    end
  end
end
