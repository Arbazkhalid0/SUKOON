# SUKOON — مکمل Flutter پروجیکٹ

یہ SUKOON اسلامی companion ایپ کا مکمل ابتدائی سورس پروجیکٹ ہے۔ رنگ ریفرنس کے مطابق رکھے گئے ہیں: Black `#000000`, Violet `#7E3BED`, White `#FFFFFF`, Lime `#C6FF34`۔

## اس پروجیکٹ میں کیا ہے؟
- Home dashboard اور bottom navigation
- Prayer Tracker (نمازوں کو مکمل نشان لگانا)
- Digital Tasbeeh (کاؤنٹر اور 33/99/100 ہدف)
- Azkar (صبح، شام، روزانہ ٹیب)
- Islamic Calendar کا ابتدائی UI
- Daily Reflection
- Settings (notifications، appearance toggle، language selector)
- مشترکہ theme، colors اور reusable cards
- GitHub Actions workflow جو Android platform files بناتا، analyze کرتا اور APK تیار کرتا ہے

## GitHub میں اپ لوڈ
1. ZIP کو اپنے فون یا کمپیوٹر میں Extract کریں۔
2. GitHub پر `SUKOON` repository کھولیں۔
3. `Add file` → `Upload files` منتخب کریں۔
4. ZIP کے اندر موجود `SUKOON_COMPLETE` فولڈر کے **اندر کی تمام فائلیں اور فولڈرز** اپ لوڈ کریں؛ فولڈر خود ایک اضافی سطح کے طور پر نہ ڈالیں۔
5. Commit changes کریں۔
6. `Actions` میں `Build SUKOON Android APK` چلنے دیں۔
7. کامیاب workflow کے اندر `SUKOON-Android-APK` artifact ڈاؤن لوڈ کریں۔

> اگر موبائل GitHub ویب سائٹ پر فولڈر اپ لوڈ مشکل ہو تو Chrome میں Desktop site استعمال کریں یا فائلیں مرحلہ وار اپ لوڈ کریں۔

## اہم راستے
- `lib/main.dart` — ایپ کا آغاز
- `lib/app/sukoon_app.dart` — مرکزی Material app
- `lib/core/theme/app_colors.dart` — چار بنیادی رنگ
- `lib/core/theme/app_theme.dart` — ایپ کا theme
- `lib/features/home/home_screen.dart` — Home
- `lib/features/prayer/prayer_screen.dart` — Prayer Tracker
- `lib/features/tasbeeh/tasbeeh_screen.dart` — Tasbeeh
- `lib/features/azkar/azkar_screen.dart` — Azkar
- `lib/features/calendar/calendar_screen.dart` — Calendar
- `lib/features/reflection/reflection_screen.dart` — Reflection
- `lib/features/settings/settings_screen.dart` — Settings
- `.github/workflows/android-build.yml` — APK build automation

## موجودہ ورژن کی حدود
یہ ایک مکمل قابلِ توسیع UI starter ہے، مگر ابھی حقیقی نماز کے اوقات/location، درست Hijri conversion، مکمل مستند Azkar database، notifications scheduling، cloud backup، اور مکمل Urdu RTL translation/backend شامل نہیں۔ Calendar میں دکھائی گئی تاریخیں illustrative ہیں، تصدیق شدہ live Hijri date نہیں۔ انہیں client delivery سے پہلے درست data source سے جوڑنا ضروری ہے۔
