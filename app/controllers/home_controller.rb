class HomeController < ApplicationController
  allow_unauthenticated_access only: %i[ index show ]
  def index
  end
end
