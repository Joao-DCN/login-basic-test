class LoginPage < SitePrism::Page
  set_url ''
  element :userName, "[data-test='username']"
  element :userPassword, "[data-test='password']"
  element :loginButton, "[data-test='login-button']"
  element :messageError, "[data-test='error']"

  def userLogin(user,password)
    userName.set (user)
    userPassword.set (password)
    loginButton.click
  end

  def checkInvalidUser
    wait_until_messageError_visible
    expect(messageError.text).to eql(
      "Epic sadface: Username and password do not match any user in this service"
    )
  end

  def checkLockedUser
    wait_until_messageError_visible
    expect(messageError.text).to eql(
      "Epic sadface: Sorry, this user has been locked out."
    )
  end

end

