# Robot Calculator Automation

Robot Framework + Appium conversion for:

- iOS calculator automation originally implemented with XCUITest
- Android calculator automation originally implemented with native Compose tests

## Project structure

```text
robot-calculator-automation/
├── apps/
│   └── .gitkeep
├── configs/
│   ├── android_variables.robot
│   └── ios_variables.robot
├── docs/
│   └── android-compose-appium-patch.md
├── keywords/
│   ├── calculator_keywords.robot
│   └── mobile_keywords.robot
├── resources/
│   ├── android_locators.robot
│   └── ios_locators.robot
├── scripts/
│   └── run_tests.sh
├── tests/
│   ├── android_calculator.robot
│   └── ios_calculator.robot
├── .gitignore
├── README.md
└── requirements.txt
```

## Where to add the apps

Place your generated app binaries inside the `apps/` folder:

```text
apps/calculator-android.apk
apps/calculator-ios.app
apps/calculator-ios.ipa
```

Use `.app` for iOS simulator tests and `.ipa` for real iOS device tests.

The `apps/` folder is ignored by Git, except for `.gitkeep`, so binaries are not committed.

## Setup

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

Install Appium and drivers:

```bash
npm install -g appium
appium driver install uiautomator2
appium driver install xcuitest
```

Start Appium:

```bash
appium
```

## Run Android tests

```bash
robot -d results/android tests/android_calculator.robot
```

## Run iOS tests

```bash
robot -d results/ios tests/ios_calculator.robot
```

## Important Android note

Jetpack Compose `testTag` is not always exposed to Appium automatically. See:

```text
docs/android-compose-appium-patch.md
```

You may need to map `testTag` to accessibility/resource-id using Compose semantics.
