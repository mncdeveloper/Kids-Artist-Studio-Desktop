# Flutter ProGuard Rules
# Add project-specific ProGuard rules here.
# By default, these rules are combined with those in
# /path/to/sdk/tools/proguard/proguard-android.txt
#
# For more details, see
# http://developer.android.com/guide/developing/tools/proguard.html

# Flutter-specific rules
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }
-keep class com.google.firebase.** { *; } # Optional: if using Firebase later

# Custom project rules
-keep class com.mncdev.kidsartiststudio.** { *; }

# Fix for missing Play Core classes in Flutter
-dontwarn com.google.android.play.core.**
