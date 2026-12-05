# YouTube Downloader Pro — Bale Bot

نسخه آماده برای GitHub و Render. فایل اصلی برنامه فقط `bot.py` است؛ عکس خوش‌آمدگویی نیز داخل همین فایل جاسازی شده است.

## فایل‌ها
- `bot.py`: کد اصلی ربات و عکس داخلی
- `requirements.txt`: وابستگی‌های پایتون
- `Dockerfile`: نصب FFmpeg و اجرای ربات روی Render
- `render.yaml`: تنظیمات استقرار Render
- `.gitignore`: جلوگیری از ارسال فایل‌های محرمانه و دیتابیس به GitHub

## متغیرهای محیطی ضروری
در Render → Environment این موارد را وارد کن:

| نام | مقدار |
|---|---|
| `BALE_BOT_TOKEN` | توکن جدید ربات بله |
| `YOUTUBE_API_KEY` | کلید YouTube Data API |
| `ADMIN_IDS` | `955311935` |

اختیاری:
- `AI_API_KEY`: برای خلاصه‌سازی هوشمند
- `AI_BASE_URL`: پیش‌فرض `https://api.openai.com/v1`
- `AI_MODEL`: پیش‌فرض `gpt-4o-mini`
- `MAX_CONCURRENT_DOWNLOADS`: پیش‌فرض `2`
- `MAX_PLAYLIST_ITEMS`: پیش‌فرض `20`
- `DATABASE_PATH`: مسیر فایل SQLite؛ در دیسک پایدار قابل تنظیم است.

## استقرار در GitHub
1. یک Repository جدید بساز.
2. همه فایل‌های این پوشه را در ریشه Repository بارگذاری کن.
3. مطمئن شو `.env`، توکن و کلیدها را در GitHub قرار نمی‌دهی.
4. Repository را به Render متصل کن.

## استقرار در Render
1. در Render گزینه New → Blueprint را انتخاب کن و Repository را متصل کن؛ یا از New → Web Service استفاده کن.
2. اگر Blueprint را انتخاب کردی، فایل `render.yaml` خوانده می‌شود و سرویس Docker ساخته می‌شود.
3. در Environment مقدار `BALE_BOT_TOKEN` و `YOUTUBE_API_KEY` را وارد کن.
4. Deploy را بزن و لاگ‌ها را بررسی کن.

این برنامه از Long Polling استفاده می‌کند و یک مسیر `/health` برای بررسی سلامت سرویس ارائه می‌دهد.

## نکته مهم درباره رایگان بودن و روشن‌ماندن
پلن رایگان Render تضمین روشن‌ماندن دائمی ندارد: سرویس رایگان وب پس از ۱۵ دقیقه بدون ترافیک ورودی به خواب می‌رود، ممکن است در هر زمان restart شود و فایل‌سیستم محلی آن پایدار نیست. مسیر `/health` فقط برای health check است و تضمین ضدخواب نیست. برای اجرای واقعاً ۲۴ساعته از پلن پولی بدون spin-down استفاده کن.

## نکته دیتابیس
دیتابیس این نسخه SQLite است. روی Render رایگان فایل‌های محلی پس از restart/redeploy یا sleep از بین می‌روند؛ برای نگهداری دائمی تاریخچه، علاقه‌مندی‌ها، VIP و کاربران، باید دیتابیس خارجی پایدار یا دیسک پایدار روی سرویس پولی تنظیم شود.

## امنیت
توکن بله و کلید YouTube قبلی داخل نسخه آپلودشده به‌صورت متن آشکار بودند. آن‌ها را از پنل‌های مربوطه تعویض/لغو کن و فقط مقادیر جدید را در Environment وارد کن. هیچ‌وقت کلید واقعی را در GitHub commit نکن.

## اجرای محلی
```bash
pip install -r requirements.txt
# سپس متغیرهای محیطی BALE_BOT_TOKEN و YOUTUBE_API_KEY را تنظیم کن
python bot.py
```
