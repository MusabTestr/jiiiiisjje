# تطبيق مرحباً

تطبيق iOS بسيط بـ SwiftUI: عند فتحه يعرض كلمة «مرحباً»، مع زر لسماعها منطوقة بالعربية.

## بناء IPA عبر GitHub Actions

1. ارفع هذا المشروع إلى مستودع على GitHub.
2. ادفع إلى فرع `main` أو شغّل Workflow باسم **Build IPA** يدويًا من تبويب Actions.
3. بعد نجاح البناء، حمّل الـ Artifact باسم `MarhabaApp-unsigned-ipa`.
4. بداخله ملف `MarhabaApp-unsigned.ipa`.

## ملاحظة عن التوقيع

الـ IPA الناتج **غير موقّع**، لأن التوقيع الرسمي يحتاج حساب Apple Developer وشهادة وProvisioning Profile.
لتثبيته على آيفونك ستحتاج إعادة توقيعه بأداة مثل AltStore أو Sideloadly بحساب Apple ID الخاص بك، أو توقيعه بشهادتك الخاصة.
