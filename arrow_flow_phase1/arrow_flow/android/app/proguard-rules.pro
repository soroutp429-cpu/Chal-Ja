# Flutter wrapper classes must never be stripped.
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.**  { *; }
-keep class io.flutter.util.**  { *; }
-keep class io.flutter.view.**  { *; }
-keep class io.flutter.**  { *; }
-keep class io.flutter.plugins.**  { *; }
-dontwarn io.flutter.embedding.**

# Hive stores type adapters by generated class name — must survive R8.
-keep class * extends com.google.gson.TypeAdapter
-keep class **$TypeAdapter { *; }
-keep,allowobfuscation,allowshrinking class * extends hive.HiveObject

# Google Mobile Ads / Play Billing reflectively resolve some classes.
-keep class com.google.android.gms.ads.** { *; }
-keep class com.android.billingclient.** { *; }
-dontwarn com.google.android.gms.**

# Keep our own model classes (Hive adapters + JSON round-tripping rely on
# field names surviving obfuscation).
-keep class com.arrowflow.game.** { *; }
