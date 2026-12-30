# Keep WebView JavaScript Bridge methods
-keepclassmembers class com.auravault.app.MainActivity$AndroidBridge {
    @android.webkit.JavascriptInterface <methods>;
}
