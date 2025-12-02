#language: pt
Funcionalidade: Sistema de login
  Para ter acesso ao sistema
  O usuario do Saucedemo
  Deseja logar no site

  Cenario: Login com sucesso
    Dado que o usuario esteja na tela de login
    Quando ele digitar credenciais validas
    Entao deve acessar o site com sucesso

  Cenario: Login com usuario invalido
    Dado que o usuario esteja na tela de login
    Quando ele digitar credenciais invalidas
    Entao deve visualizar uma mensagem de erro informando credenciais invalidas

  Cenario: Login com usuario bloqueado
    Dado que o usuario esteja na tela de login
    Quando ele digitar credenciais bloqueadas
    Entao deve visualizar uma mensagem de erro informando usuario bloqueado
