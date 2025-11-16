# دليل التثبيت الكامل لـ WPP4Delphi

هذا الدليل يشرح بالتفصيل كيفية تثبيت `WPP4Delphi` والمكونات التي يعتمد عليها (`CEF4Delphi`) في بيئة تطوير دلفي الخاصة بك. يرجى اتباع الخطوات بالترتيب وبدقة.

## نظرة عامة على المكونات

*   **CEF4Delphi:** هو اختصار لـ "Chromium Embedded Framework for Delphi". يسمح لك بدمج متصفح الويب Chromium (الذي بُني عليه جوجل كروم) داخل تطبيقات دلفي الخاصة بك.
*   **WPP4Delphi:** هو المكون الرئيسي الذي نستخدمه. يستخدم `CEF4Delphi` لتشغيل نسخة من WhatsApp Web في الخلفية والتحكم فيها برمجيًا لإرسال واستقبال الرسائل.

---

## الخطوة 1: تنزيل الملفات المطلوبة

ستحتاج إلى تنزيل ثلاثة أشياء: شفرة مصدر CEF4Delphi، شفرة مصدر WPP4Delphi، والملفات الثنائية (binaries) الخاصة بـ Chromium.

1.  **تنزيل WPP4Delphi:**
    *   اذهب إلى صفحة المشروع على GitHub: [https://github.com/wppconnect-team/WPP4Delphi](https://github.com/wppconnect-team/WPP4Delphi)
    *   انقر على الزر الأخضر `Code` ثم اختر `Download ZIP`.
    *   قم بفك ضغط الملف في مجلد يسهل الوصول إليه، على سبيل المثال: `C:\Delphi\Components\WPP4Delphi`.

2.  **تنزيل CEF4Delphi:**
    *   اذهب إلى صفحة الإصدارات: [https://github.com/salvadordf/CEF4Delphi/releases](https://github.com/salvadordf/CEF4Delphi/releases)
    *   قم بتنزيل أحدث إصدار (ملف `Source code (zip)`).
    *   قم بفك ضغط الملف في مجلد منفصل، على سبيل المثال: `C:\Delphi\Components\CEF4Delphi`.

3.  **تنزيل الملفات الثنائية لـ Chromium (CEF Binaries):**
    *   **مهم:** WPP4Delphi يعمل بشكل أفضل مع إصدار محدد من هذه الملفات. بناءً على وثائقهم، الإصدار الموصى به هو `109.1.18`.
    *   **رابط مباشر لـ 32-bit:** [CEF Binaries 32-bit for Windows](https://cef-builds.spotifycdn.com/cef_binary_109.1.18+gf1c41e4+chromium-109.0.5414.120_windows32.tar.bz2)
    *   **رابط مباشر لـ 64-bit:** [CEF Binaries 64-bit for Windows](https://cef-builds.spotifycdn.com/cef_binary_109.1.18+gf1c41e4+chromium-109.0.5414.120_windows64.tar.bz2)
    *   ستحتاج إلى برنامج مثل 7-Zip لفك ضغط هذه الملفات (لأنها مضغوطة مرتين `tar.bz2`).
    *   قم بفك ضغط الإصدار الذي تحتاجه (أو كليهما) في مجلد منفصل، على سبيل المثال: `C:\Delphi\Components\CEF-Binaries`. **ستحتاج هذه الملفات لاحقًا عند تشغيل التطبيق.**

---

## الخطوة 2: تثبيت CEF4Delphi

1.  **افتح دلفي (Delphi IDE).**
2.  اذهب إلى `Tools > Options`.
3.  في القائمة اليسرى، اذهب إلى `Language > Delphi > Library`.
4.  في حقل `Library path`، انقر على زر `...` وأضف المسار إلى مجلد `source` داخل المجلد الذي قمت بفك ضغط `CEF4Delphi` فيه.
    *   مثال: `C:\Delphi\Components\CEF4Delphi\source`
5.  انقر `OK` لحفظ الإعدادات.
6.  الآن، اذهب إلى `File > Open...` وافتح ملف الحزمة `CEF4Delphi.dpk` من المسار التالي:
    *   `C:\Delphi\Components\CEF4Delphi\packages\CEF4Delphi.dpk`
7.  في نافذة `Project Manager` على اليمين، انقر بزر الماوس الأيمن على `CEF4Delphi.bpl` واختر `Build`.
8.  بعد اكتمال الـ Build بنجاح، انقر بزر الماوس الأيمن مرة أخرى واختر `Install`.
9.  يجب أن تظهر رسالة تفيد بأنه تم تثبيت المكونات. أغلق نافذة المشروع هذه (لا تحفظ التغييرات إذا طُلب منك).

---

## الخطوة 3: تثبيت WPP4Delphi

1.  اذهب مرة أخرى إلى `Tools > Options > Language > Delphi > Library`.
2.  أضف المسارات التالية (واحدًا تلو الآخر) من مجلد `WPP4Delphi` الخاص بك:
    *   `C:\Delphi\Components\WPP4Delphi\Source\Model`
    *   `C:\Delphi\Components\WPP4Delphi\Source\Services`
    *   `C:\Delphi\Components\WPP4Delphi\Source\View`
    *   `C:\Delphi\Components\WPP4Delphi\Source\Other`
    *   `C:\Delphi\Components\WPP4Delphi\Packages\Compilados`
3.  **ملاحظة هامة:** داخل مجلد `Compilados`، توجد مجلدات فرعية لإصدارات دلفي المختلفة (`D23`, `D24`, إلخ). **يجب** أن تضيف المسار المحدد لإصدار دلفي الذي تستخدمه.
    *   على سبيل المثال، إذا كنت تستخدم Delphi 10.3 Rio، فستضيف المسار: `C:\Delphi\Components\WPP4Delphi\Packages\Compilados\D26`.
4.  انقر `OK` لحفظ الإعدادات.
5.  الآن، اذهب إلى `File > Open...` وافتح ملف الحزمة `TWPP4DelphiCollection.dpk` من المسار التالي:
    *   `C:\Delphi\Components\WPP4Delphi\Packages\TWPP4DelphiCollection.dpk`
6.  في نافذة `Project Manager`، انقر بزر الماوس الأيمن على `TWPP4DelphiCollection.bpl` واختر `Build`.
7.  بعد اكتمال الـ Build، انقر بزر الماوس الأيمن مرة أخرى واختر `Install`.
8.  يجب أن تظهر رسالة تفيد بتثبيت المكون. أغلق نافذة المشروع.

---

## الخطوة 4: التحقق النهائي

إذا تمت كل الخطوات بشكل صحيح، يجب أن تجد مكونًا جديدًا اسمه `TWPP4DelphiClient` في لوحة المكونات الخاصة بك (غالبًا تحت تبويب `WPPConnect`).

**أنت الآن جاهز لاستخدام المكون في المشاريع!**
