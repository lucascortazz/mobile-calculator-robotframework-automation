*** Settings ***
Resource    ../configs/android_variables.robot
Resource    ../resources/android_locators.robot
Resource    ../keywords/mobile_keywords.robot
Resource    ../keywords/calculator_keywords.robot

Suite Setup       Open Android Calculator App
Suite Teardown    Close Calculator App
Test Setup        Wait Until Calculator Is Ready    ${ANDROID_DISPLAY}

*** Test Cases ***
Should Add Two Numbers On Android
    Clear Calculator    ${ANDROID_BUTTON_CLEAR}
    Enter Simple Addition
    ...    ${ANDROID_BUTTON_1}
    ...    ${ANDROID_BUTTON_ADD}
    ...    ${ANDROID_BUTTON_2}
    ...    ${ANDROID_BUTTON_EQUALS}
    Display Should Show    ${ANDROID_DISPLAY}    3

Should Subtract Two Numbers On Android
    Clear Calculator    ${ANDROID_BUTTON_CLEAR}
    Enter Simple Subtraction
    ...    ${ANDROID_BUTTON_5}
    ...    ${ANDROID_BUTTON_SUB}
    ...    ${ANDROID_BUTTON_3}
    ...    ${ANDROID_BUTTON_EQUALS}
    Display Should Show    ${ANDROID_DISPLAY}    2

Should Multiply Two Numbers On Android
    Clear Calculator    ${ANDROID_BUTTON_CLEAR}
    Enter Simple Multiplication
    ...    ${ANDROID_BUTTON_4}
    ...    ${ANDROID_BUTTON_MUL}
    ...    ${ANDROID_BUTTON_2}
    ...    ${ANDROID_BUTTON_EQUALS}
    Display Should Show    ${ANDROID_DISPLAY}    8

Should Divide Two Numbers On Android
    Clear Calculator    ${ANDROID_BUTTON_CLEAR}
    Enter Simple Division
    ...    ${ANDROID_BUTTON_8}
    ...    ${ANDROID_BUTTON_DIV}
    ...    ${ANDROID_BUTTON_2}
    ...    ${ANDROID_BUTTON_EQUALS}
    Display Should Show    ${ANDROID_DISPLAY}    4
