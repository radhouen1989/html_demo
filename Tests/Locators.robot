*** Settings ***
Library    SeleniumLibrary


*** Variables ***
${BROWSER} =  chrome
${URL} =  https://www.amazon.fr/

*** Test Cases ***
Should be able to do somthing
    Open Browser    ${URL}  ${BROWSER}
   # Click Link      id=nav-your
   # Click Link      xpath=//div[@id='nav-xshop']/ul[@class='nav-ul']//a[@href='/gp/bestsellers/?ref_=nav_cs_bestsellers']
   # Mouse Over      xpath=//div[@id='nav-link-accountList']//span[1]
    Mouse Over      id=nav-link-accountList-nav-line-1
    Sleep    2s

    #dans le mouce over precedent on a ouvert une liste de "li" puis on a inspecté une option de cette liste et on a cliqué dessus.
    #pour l'inspection on a choisi le selecteur "href", => ce qu'il faut dans cecas c'est d'enlevé le mot "href" et copier le rest on
    #ajoutant au le prefix "default" qui permet d'enlevé le conflit avec le "=" qui se trouve deja au milieu de selecteur
    Click Link      default=/gp/css/homepage.html?ref_=nav_AccountFlyout_ya

    #Click Link      span=nav-line-1
    Sleep    2s
    Close Browser