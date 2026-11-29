# نظام الحفظ — ملخص التعديلات

## ملفات جديدة (lib/features/hifz/)
- data/: hifz_models, hifz_srs (مراجعة متباعدة), hifz_store (التخزين + الهدف + السلسلة), hifz_quiz (أسئلة), hifz_text, hifz_messages (رسائل تشجيعية), hifz_achievements
- presentation/screens/: home, learn (تحفيظ), review (مراجعة), exam (أسئلة + شفهي), goal (هدف/حاسبة), map (خريطة حفظي), stats (إحصائيات وإنجازات), settings
- presentation/widgets/: hifz_widgets, hifz_flow, hifz_entry_button

## ملفات معدّلة
- quran_screen.dart: زر «نظام الحفظ» تحت «تصفح السور» (مع عدّاد المراجعات)
- notification_ids.dart: نطاق 258000–258999
- notification_plan_builders.dart: hifzForDay (ورد الصباح / تذكير المراجعة / حماية السلسلة والعودة)
- prayer_scheduler_service.dart: استدعاء hifzForDay
- notification_service.dart: إضافة isKhatma/isRamadanNight/isHifz لقائمة الإشعارات القديمة (isStale) — يصلح أيضًا أن إشعارات الختمة/رمضان القديمة لم تكن تُلغى
- app_navigator.dart: مسارات hifz / hifz:review / hifz:learn

لا تحتاج حزم جديدة (نفس الحزم الموجودة). لم أستطع تشغيل flutter analyze هنا (لا يوجد SDK) — شغّله أولًا.
