Dado('que o usuario esteja na tela de login') do
  login.load
end

Quando('ele digitar credenciais validas') do
  login.userLogin(
    CREDENTIALS[:validUser][:username],
    CREDENTIALS[:validUser][:password]
  )
end

Entao('deve acessar o site com sucesso') do
  home.checkLoginSuccessful
end

Quando('ele digitar credenciais invalidas') do
  login.userLogin(
    CREDENTIALS[:invalidUser][:username],
    CREDENTIALS[:invalidUser][:password]
  )
end

Entao('deve visualizar uma mensagem de erro informando credenciais invalidas') do
  login.checkInvalidUser
end

Quando('ele digitar credenciais bloqueadas') do
  login.userLogin(
    CREDENTIALS[:lockedUser][:username],
    CREDENTIALS[:lockedUser][:password]
  )
end

Entao('deve visualizar uma mensagem de erro informando usuario bloqueado') do
  login.checkLockedUser
end
