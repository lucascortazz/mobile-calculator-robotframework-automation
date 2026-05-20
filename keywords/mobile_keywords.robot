*** Settings ***
Library    AppiumLibrary

*** Keywords ***
Open Android Calculator App
    Open Application
    ...    ${APPIUM_SERVER}
    ...    platformName=${ANDROID_PLATFORM_NAME}
    ...    automationName=${ANDROID_AUTOMATION_NAME}
    ...    deviceName=${ANDROID_DEVICE_NAME}
    ...    app=${ANDROID_APP}
    ...    appPackage=${ANDROID_APP_PACKAGE}
    ...    appActivity=${ANDROID_APP_ACTIVITY}
    ...    noReset=${ANDROID_NO_RESET}
    ...    newCommandTimeout=${ANDROID_NEW_COMMAND_TIMEOUT}

Open iOS Calculator App
    Open Application
    ...    ${APPIUM_SERVER}
    ...    platformName=${IOS_PLATFORM_NAME}
    ...    automationName=${IOS_AUTOMATION_NAME}
    ...    deviceName=${IOS_DEVICE_NAME}
    ...    platformVersion=${IOS_PLATFORM_VERSION}
    ...    app=${IOS_APP}
    ...    bundleId=${IOS_BUNDLE_ID}
    ...    noReset=${IOS_NO_RESET}
    ...    newCommandTimeout=${IOS_NEW_COMMAND_TIMEOUT}

Close Calculator App
    Close Application

Wait Until Calculator Is Ready
    [Arguments]    ${display_locator}
    Wait Until Page Contains Element    ${display_locator}    timeout=15s
