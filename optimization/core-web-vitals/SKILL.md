---
name: azria-web-vitals
description: "אופטימיזציית Core Web Vitals - המדדים הקריטיים של גוגל. מופעל כאשר המשתמש מבקש: 'שפר מהירות', 'תקן LCP', 'CLS', 'INP', 'מדדי גוגל', 'web vitals'."
author: AzriaSolutions
version: 1.0.0
---

# Azria Web Vitals | מדדי הליבה של גוגל

אופטימיזציה של Core Web Vitals לשיפור דירוג SEO וחוויית משתמש.

> פותח על ידי **AzriaSolutions** | תמיכה מלאה בעברית

## שלושת המדדים הקריטיים

| מדד | מה מודד | תקין | צריך עבודה | חלש |
|-----|---------|------|-----------|-----|
| **LCP** | מהירות טעינה | ≤ 2.5 שניות | ≤ 4 שניות | > 4 שניות |
| **INP** | מהירות תגובה | ≤ 200ms | ≤ 500ms | > 500ms |
| **CLS** | יציבות ויזואלית | ≤ 0.1 | ≤ 0.25 | > 0.25 |

## מדידה

### JavaScript
```javascript
import { onLCP, onINP, onCLS } from 'web-vitals';

onLCP(console.log);
onINP(console.log);
onCLS(console.log);
```

### שורת פקודה
```bash
npx lighthouse https://your-site.com --only-categories=performance
```

---

## שיפור LCP (טעינה)

### אלמנטים נפוצים של LCP
- תמונות hero
- בלוקי טקסט גדולים
- תמונות poster של וידאו

### פתרונות

**טעינה מוקדמת של משאב LCP**
```html
<link rel="preload" as="image" href="hero.webp" fetchpriority="high">
```

**הסרת משאבים חוסמים**
```html
<link rel="preload" href="styles.css" as="style" onload="this.onload=null;this.rel='stylesheet'">
<script src="app.js" defer></script>
```

**אופטימיזציית תמונות**
```html
<img src="hero.webp" fetchpriority="high" decoding="async" width="1200" height="600" alt="תיאור">
```

---

## שיפור INP (תגובתיות)

### גורמים לתגובתיות איטית
- משימות JavaScript ארוכות (> 50ms)
- handlers כבדים
- DOM גדול
- חסימת thread ראשי

### פתרונות

**פיצול משימות ארוכות**
```javascript
async function processItems(items) {
  for (const item of items) {
    heavyProcess(item);
    await scheduler.yield();
  }
}
```

**Web Workers לחישובים כבדים**
```javascript
const worker = new Worker('processor.js');
worker.postMessage(data);
worker.onmessage = (e) => updateUI(e.data);
```

**Debounce ל-handlers**
```javascript
const handleInput = debounce((e) => {
  // עיבוד קלט
}, 150);
```

---

## שיפור CLS (יציבות)

### גורמים להזזות
- תמונות ללא מידות
- פרסומות ללא מקום שמור
- תוכן דינמי מוזרק
- גופנים גורמים להזזה

### פתרונות

**מידות לתמונות**
```html
<img src="photo.jpg" width="800" height="600" alt="תמונה">
```

```css
img {
  aspect-ratio: 16 / 9;
  width: 100%;
  height: auto;
}
```

**מקום שמור לתוכן דינמי**
```css
.ad-slot {
  min-height: 250px;
}
```

**אופטימיזציית גופנים**
```css
@font-face {
  font-family: 'Custom';
  src: url('font.woff2') format('woff2');
  font-display: swap;
}
```

---

## צ'קליסט מהיר

- [ ] טעינה מוקדמת לתמונת LCP עם fetchpriority="high"
- [ ] מידות width/height לכל התמונות
- [ ] defer ל-JavaScript לא קריטי
- [ ] font-display: swap לגופנים
- [ ] מקום שמור לפרסומות
- [ ] דחיסת תמונות
- [ ] דחיסת טקסט (gzip/brotli)
- [ ] שימוש ב-CDN

---
**AzriaSolutions** | פתרונות דיגיטליים מתקדמים
