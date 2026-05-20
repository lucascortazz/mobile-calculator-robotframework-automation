# Android Compose Appium Patch

Jetpack Compose `testTag` values are great for Compose UI tests, but Appium does not always see them as accessibility IDs by default.

To make the Android locators in this Robot Framework project work reliably, expose the tags through accessibility semantics.

## Option 1: Use contentDescription

Example:

```kotlin
Button(
    modifier = Modifier.semantics {
        contentDescription = "calculator_button_1"
    },
    onClick = { /* ... */ }
) {
    Text("1")
}
```

Then Robot Framework can use:

```robot
accessibility_id=calculator_button_1
```

## Option 2: Use testTagsAsResourceId

At the root of the Compose screen:

```kotlin
Column(
    modifier = Modifier.semantics {
        testTagsAsResourceId = true
    }
) {
    // Calculator UI
}
```

Then keep your existing test tags:

```kotlin
Modifier.testTag("calculator_button_1")
```

Depending on the Android version and Appium driver behavior, you may need to locate elements by `id` instead of `accessibility_id`.

Example Robot locator:

```robot
id=calculator_button_1
```

If you choose this approach, update `resources/android_locators.robot` accordingly.

## Recommended convention

Use consistent IDs:

```text
calculator_result
calculator_button_0
calculator_button_1
calculator_button_2
calculator_button_3
calculator_button_4
calculator_button_5
calculator_button_6
calculator_button_7
calculator_button_8
calculator_button_9
calculator_button_add
calculator_button_subtract
calculator_button_multiply
calculator_button_divide
calculator_button_equals
calculator_button_clear
calculator_button_decimal
```
