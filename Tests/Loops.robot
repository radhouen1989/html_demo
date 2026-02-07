*** Settings ***
Library     String


*** Variables ***
${Index} =   100
${RANDOM_STRING} =  54


# j'ai fait cette parti tous seule, pour voir les loops avec l'ancienne et la nouvelle structure=> voir projet:conditionals dans workplace
*** Test Cases ***
FOR Loop with Upper Bounds Range
    [Documentation]     This gives us a 0 based range
    FOR ${Index}    IN RANGE    5
      Do Something     ${Index}
      ${RANDOM_STRING} =  Generate Random String  ${Index}
      log   ${RANDOM_STRING}
    END


FOR Loop with Upper Bounds Range
    [Documentation]  This gives us a 0 based range
    FOR  ${Index}  IN RANGE  5
      Do Something  ${Index}
      ${RANDOM_STRING} =  Generate Random String  ${Index}
      Log  ${RANDOM_STRING}
    END

FOR Loop with Start and finish Range
    [Documentation]     No longer a 0 based range because I provided start
    :FOR ${Index}    IN RANGE    1  4
    \   DO Somthing     ${Index}
    \   ${RANDOM_STRING} =  Generate Random String  ${Index}
    \   log   ${RANDOM_STRING}


*** Keywords ***
Do Something
    [Arguments]  ${PassedIndex}
    Log  I was passed a value of ${PassedIndex}!

A Repeatable Keyword
    Log  I am being repeated!