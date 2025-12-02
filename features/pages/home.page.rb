class HomePage < SitePrism::Page
  element :titelH1, :xpath, "//*[@id='header_container']/div[1]/div[2]/div"
  element :titel, "[data-test='title']"

  def checkLoginSuccessful
    expect(titelH1.text).to eql "Swag Labs"
    expect(titel.text).to eql "Products"
  end
end
