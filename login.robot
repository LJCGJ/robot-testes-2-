*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}          https://github.com/login
${BROWSER}      Chrome
${USER_FAKE}    usuario-de-teste-invalido-12345
${PASS_FAKE}    senha-super-invalida

# Locators da página de login
${LOGIN_FIELD}      id=login_field
${PASSWORD_FIELD}   id=password
${SIGN_IN_BUTTON}   name=commit

*** Test Cases ***
Deve Abrir a Pagina de Login do GitHub
    [Documentation]    Este teste verifica se a página de login do GitHub é carregada corretamente.
    [Tags]             smoke

    Open Browser    url=${URL}    browser=${BROWSER}
    Wait Until Page Contains    Sign in to GitHub
    Title Should Be             Sign in to GitHub · GitHub
    Close Browser

Deve Tentar Fazer Login Com Credenciais Invalidas
    [Documentation]    Este teste tenta logar com dados inválidos e verifica a mensagem de erro.
    [Tags]             functional    login_error

    Open Browser                url=${URL}    browser=${BROWSER}
    Input Text                  ${LOGIN_FIELD}       ${USER_FAKE}
    Input Text                  ${PASSWORD_FIELD}    ${PASS_FAKE}
    Click Button                ${SIGN_IN_BUTTON}
    Wait Until Page Contains    Incorrect username or password.
    Close Browser