# منصة سعود للرسائل المجهولة

Node.js + Express + PostgreSQL. صفحة عامة + لوحة تحكم لمالك واحد (`/admin`).

## التشغيل المحلي
1. شغّل PostgreSQL (مثلاً `docker compose up -d`).
2. على ويندوز: شغّل `start.bat` (ينسخ `.env.example` إلى `.env` ويفتحه، عبّي `SESSION_SECRET` و`ADMIN_PASSWORD`، ثم شغّله ثانية).
   يدوياً: `npm install` ثم `npm start`.
3. افتح http://localhost:3000 والإدارة على http://localhost:3000/admin
حساب المالك يُنشأ تلقائياً من `ADMIN_USERNAME` / `ADMIN_PASSWORD` عند أول تشغيل فقط (بعدها غيّر كلمة المرور من الإعدادات).
الجداول تُنشأ تلقائياً (Migrations في `server/migrations`).

## النشر على Render
1. ارفع المجلد إلى GitHub (`.env` مستثنى بـ `.gitignore`).
2. في Render: New → Blueprint → اختر المستودع (يقرأ `render.yaml` وينشئ الخدمة وقاعدة PostgreSQL).
3. اضبط `ADMIN_USERNAME` و`ADMIN_PASSWORD` عند الطلب. `SESSION_SECRET` يُولَّد تلقائياً.
4. Health Check: `/health`. الصور مخزنة داخل قاعدة البيانات، فلا شيء يضيع عند إعادة النشر.
ملاحظة: خطة قاعدة البيانات المجانية في Render لها مدة انتهاء، اختر خطة مدفوعة للاستمرار الدائم.

## الأمان باختصار
bcrypt (12 جولة) · جلسات في PostgreSQL بكوكي HttpOnly/SameSite/Secure · فرض الصلاحيات في الخادم · ترويسة CSRF مخصصة · Helmet + CSP ·
استعلامات مُعلَّمة (لا SQL Injection) · عرض النصوص بـ textContent (لا XSS) · Rate Limit للرسائل وتسجيل الدخول والتفاعلات ·
Honeypot + حد أدنى للزمن + منع التكرار · رفع الصور بفحص النوع والتوقيع والحجم · معرّف الزائر مخزّن كـ HMAC فقط (لا IP خام).
