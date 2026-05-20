*** Settings ***
Library    AppiumLibrary

*** Keywords ***
Tap Calculator Button
    [Arguments]    ${locator}
    Wait Until Page Contains Element    ${locator}    timeout=10s
    Click Element    ${locator}

Display Should Show
    [Arguments]    ${display_locator}    ${expected_value}
    Wait Until Page Contains Element    ${display_locator}    timeout=10s
    ${actual_value}=    Get Text    ${display_locator}
    Should Be Equal As Strings    ${actual_value}    ${expected_value}

Clear Calculator
    [Arguments]    ${clear_button_locator}
    Tap Calculator Button    ${clear_button_locator}

Enter Simple Addition
    [Arguments]    ${button_1}    ${button_add}    ${button_2}    ${button_equals}
    Tap Calculator Button    ${button_1}
    Tap Calculator Button    ${button_add}
    Tap Calculator Button    ${button_2}
    Tap Calculator Button    ${button_equals}

Enter Simple Subtraction
    [Arguments]    ${button_5}    ${button_sub}    ${button_3}    ${button_equals}
    Tap Calculator Button    ${button_5}
    Tap Calculator Button    ${button_sub}
    Tap Calculator Button    ${button_3}
    Tap Calculator Button    ${button_equals}

Enter Simple Multiplication
    [Arguments]    ${button_4}    ${button_mul}    ${button_2}    ${button_equals}
    Tap Calculator Button    ${button_4}
    Tap Calculator Button    ${button_mul}
    Tap Calculator Button    ${button_2}
    Tap Calculator Button    ${button_equals}

Enter Simple Division
    [Arguments]    ${button_8}    ${button_div}    ${button_2}    ${button_equals}
    Tap Calculator Button    ${button_8}
    Tap Calculator Button    ${button_div}
    Tap Calculator Button    ${button_2}
    Tap Calculator Button    ${button_equals}
