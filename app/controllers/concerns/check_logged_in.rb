
module CheckLoggedIn
    extend ActiveSupport::Concern

    def check_logged_in
        if !session[:user] || !User.exists?(session[:user])
            session[:user] = nil
            redirect_to(root_path, notice: "Log in first.")
        end
    end

    def check_admin
        if !session[:user] || !User.exists?(session[:user])
            session[:user] = nil
            redirect_to(root_path, notice: "Log in first.")
        elsif !User.find(session[:user]).admin
            redirect_to(root_path, notice: "You do not have permission to view this page.")
        end
    end

end