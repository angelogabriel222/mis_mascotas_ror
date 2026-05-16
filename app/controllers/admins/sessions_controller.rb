module Admins
  class SessionsController < Devise::SessionsController
    layout "auth"
  end
end
