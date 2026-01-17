---
name: azria-performance-audit
description: "בדיקת ביצועי אתר - זיהוי צווארי בקבוק ושיפור מהירות. מופעל כאשר המשתמש מבקש: 'האתר איטי', 'בדיקת מהירות', 'performance audit', 'slow website', 'speed optimization'."
author: AzriaSolutions
version: 1.0.0
---

# Azria Performance Audit | בדיקת ביצועי אתר

גישה שיטתית לזיהוי ותיקון בעיות ביצועים באתרים.

> פותח על ידי **AzriaSolutions** | תמיכה מלאה בעברית

## מתי להשתמש

- האתר נטען לאט
- משתמשים מדווחים על בעיות ביצועים
- לפני השקת אתר חדש
- אחרי שינויי קוד משמעותיים
- ציוני Lighthouse נמוכים

## יעדי ביצועים

| מדד | יעד | כלי |
|-----|-----|-----|
| FCP (First Contentful Paint) | < 1.8 שניות | Lighthouse |
| LCP (Largest Contentful Paint) | < 2.5 שניות | Lighthouse |
| TBT (Total Blocking Time) | < 200ms | Lighthouse |
| CLS (Cumulative Layout Shift) | < 0.1 | Lighthouse |
| TTI (Time to Interactive) | < 3.8 שניות | DevTools |

## צ'קליסט בדיקה

### 1. הערכה ראשונית
```bash
# הרצת בדיקת Lighthouse
npx lighthouse https://your-site.com --output=html --output-path=./report.html

# או שימוש ב-PageSpeed Insights API
curl "https://www.googleapis.com/pagespeedonline/v5/runPagespeed?url=YOUR_URL"
```

### 2. ניתוח רשת
- [ ] בדקו משקל כולל של הדף (יעד < 1.5MB)
- [ ] ספרו בקשות HTTP (יעד < 50)
- [ ] ודאו HTTP/2 או HTTP/3 פעיל
- [ ] בדקו משאבים חוסמי render
- [ ] נתחו את תרשים ה-waterfall לצווארי בקבוק

### 3. אופטימיזציית משאבים
- [ ] תמונות דחוסות ובגודל מתאים
- [ ] שימוש בפורמטים מודרניים (WebP, AVIF)
- [ ] CSS ממוזער ו-Critical CSS מוטמע
- [ ] JavaScript מאוגד וממוזער
- [ ] CSS/JS לא בשימוש הוסר

### 4. אסטרטגיית Caching
- [ ] Headers של browser caching מוגדרים
- [ ] CDN מוגדר לנכסים סטטיים
- [ ] Service worker לקאשינג/אופליין

### 5. ביצועי רינדור
- [ ] אין layout thrashing
- [ ] אנימציות משתמשות ב-transform/opacity
- [ ] לתמונות יש width/height
- [ ] גופנים נטענים מוקדם עם font-display

## תיקונים נפוצים

### דחיית JavaScript לא קריטי
```html
<!-- לפני -->
<script src="analytics.js"></script>

<!-- אחרי -->
<script src="analytics.js" defer></script>
```

### Lazy Loading לתמונות
```html
<img src="photo.jpg" loading="lazy" alt="תיאור">
```

### טעינה מוקדמת של משאבים קריטיים
```html
<link rel="preload" href="critical.css" as="style">
<link rel="preload" href="hero.webp" as="image">
<link rel="preconnect" href="https://fonts.googleapis.com">
```

### אופטימיזציית CSS
```html
<!-- Critical CSS מוטמע -->
<style>
  /* סגנונות above-the-fold */
</style>

<!-- CSS לא קריטי נדחה -->
<link rel="preload" href="styles.css" as="style" onload="this.onload=null;this.rel='stylesheet'">
```

## סדר עדיפויות לתיקונים

1. **קריטי**: משאבים חוסמי render, תמונות לא מותאמות
2. **גבוה**: חסר דחיסה, אין caching
3. **בינוני**: השפעת סקריפטים חיצוניים, טעינת גופנים
4. **נמוך**: אופטימיזציות קלות, code splitting

## טעויות נפוצות

| טעות | פתרון |
|------|-------|
| טעינת כל ה-JS מראש | פצלו קוד וטענו lazy |
| תמונות hero ענקיות | דחסו, השתמשו ב-srcset |
| אין caching headers | הגדירו Cache-Control כראוי |
| גופנים חוסמים | השתמשו ב-font-display: swap |
| יותר מדי בקשות HTTP | אגדו ושלבו נכסים |

---
**AzriaSolutions** | פתרונות דיגיטליים מתקדמים
