Dir[File.join(__dir__, '..', 'ruby', 'features', 'pages', '*.page.rb')].each do |file|
  require file
end

module Page 

    def login 
        @login ||= LoginPage.new
    end

    def home
        @home ||= HomePage.new
    end
    
end