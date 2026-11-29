
import json

translations = {
    'en': {
        'visitWebsite': 'Visit Our Website',
        'visitWebsiteDesc': 'Explore features, download recitations, and more',
        'viewMoreOnWebsite': 'View more on our website',
    },
    'ar': {
        'visitWebsite': 'قم بزيارة موقعنا',
        'visitWebsiteDesc': 'استكشف المميزات، التلاوات، والمزيد عبر موقعنا الرسمي',
        'viewMoreOnWebsite': 'للاطلاع على المزيد عبر الموقع',
    },
    'es': {
        'visitWebsite': 'Visite nuestro sitio web',
        'visitWebsiteDesc': 'Explore funciones, descargue recitaciones y más',
        'viewMoreOnWebsite': 'Ver más en nuestro sitio web',
    },
    'fr': {
        'visitWebsite': 'Visitez notre site web',
        'visitWebsiteDesc': 'Découvrez les fonctionnalités, récitations et plus',
        'viewMoreOnWebsite': 'En savoir plus sur notre site web',
    },
    'it': {
        'visitWebsite': 'Visita il nostro sito web',
        'visitWebsiteDesc': 'Esplora le funzionalità, scarica recitazioni e altro',
        'viewMoreOnWebsite': 'Scopri di più sul nostro sito web',
    },
    'fa': {
        'visitWebsite': 'از وب‌سایت ما دیدن کنید',
        'visitWebsiteDesc': 'امکانات بیشتر، تلاوت‌ها و اطلاعات در سایت رسمی',
        'viewMoreOnWebsite': 'برای مشاهده بیشتر در وب‌سایت',
    },
    'ur': {
        'visitWebsite': 'ہماری ویب سائٹ دیکھیں',
        'visitWebsiteDesc': 'خصوصیات، تلاوتیں اور مزید تفصیلات کے لیے',
        'viewMoreOnWebsite': 'ویب سائٹ پر مزید دیکھیں',
    },
    'hi': {
        'visitWebsite': 'हमारी वेबसाइट पर जाएं',
        'visitWebsiteDesc': 'सुविधाएं देखें, तिलावत डाउनलोड करें और अधिक',
        'viewMoreOnWebsite': 'वेबसाइट पर अधिक देखें',
    }
}

for lang, data in translations.items():
    path = f'D:/Boshra/lib/l10n/app_{lang}.arb'
    try:
        with open(path, 'r', encoding='utf-8') as f:
            arb = json.load(f)
        arb.update(data)
        with open(path, 'w', encoding='utf-8') as f:
            json.dump(arb, f, ensure_ascii=False, indent=2)
        print(f'Updated {lang} with {len(data)} keys.')
    except Exception as e:
        print(f'Error updating {lang}: {e}')
