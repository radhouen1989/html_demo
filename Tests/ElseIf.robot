#*** Settings ***
#Library    SeleniumLibrary


*** Variables ***
${MY_VALUE} =   100


*** Test Cases ***
Testing a true If statement
        Run Keyword If    ${MY_VALUE} > 50  Keyword 1

 Testing a false If statement
        Run Keyword If    ${MY_VALUE} > 200  Keyword 1

 Testing a false If/Else statement
        Run Keyword If    ${MY_VALUE} > 200  Keyword 1 
        ...     ELSE   keyword 2

Testing a false If/Else If/Else statement
        Run Keyword If    ${MY_VALUE} > 200  Keyword 1 
        ...     ELSE IF    ${MY_VALUE} == 10  keyword 2
        ...      ELSE   keyword 3

*** Keywords ***
keyword 1
        log    I'm keyword 1
keyword 2
        Log    I'm keyword 2
keyword 3
        Log    I'm keyword 3