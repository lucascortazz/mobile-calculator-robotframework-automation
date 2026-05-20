*** Settings ***
Resource    ../configs/ios_variables.robot
Resource    ../resources/ios_locators.robot
Resource    ../keywords/mobile_keywords.robot
Resource    ../keywords/calculator_keywords.robot

Suite Setup       Open iOS Calculator App
Suite Teardown    Close Calculator App
Test Setup        Wait Until Calculator Is Ready    ${IOS_DISPLAY}

*** Test Cases ***
Should Add Two Numbers On iOS
    Clear Calculator    ${IOS_BUTTON_CLEAR}
    Enter Simple Addition
    ...    ${IOS_BUTTON_1}
    ...    ${IOS_BUTTON_ADD}
    ...    ${IOS_BUTTON_2}
    ...    ${IOS_BUTTON_EQUALS}
    Display Should Show    ${IOS_DISPLAY}    3

Should Subtract Two Numbers On iOS
    Clear Calculator    ${IOS_BUTTON_CLEAR}
    Enter Simple Subtraction
    ...    ${IOS_BUTTON_5}
    ...    ${IOS_BUTTON_SUB}
    ...    ${IOS_BUTTON_3}
    ...    ${IOS_BUTTON_EQUALS}
    Display Should Show    ${IOS_DISPLAY}    2

Should Multiply Two Numbers On iOS
    Clear Calculator    ${IOS_BUTTON_CLEAR}
    Enter Simple Multiplication
    ...    ${IOS_BUTTON_4}
    ...    ${IOS_BUTTON_MUL}
    ...    ${IOS_BUTTON_2}
    ...    ${IOS_BUTTON_EQUALS}
    Display Should Show    ${IOS_DISPLAY}    8

Should Divide Two Numbers On iOS
    Clear Calculator    ${IOS_BUTTON_CLEAR}
    Enter Simple Division
    ...    ${IOS_BUTTON_8}
    ...    ${IOS_BUTTON_DIV}
    ...    ${IOS_BUTTON_2}
    ...    ${IOS_BUTTON_EQUALS}
    Display Should Show    ${IOS_DISPLAY}    4
