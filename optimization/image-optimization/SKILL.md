---
name: azria-image-optimizer
description: "אופטימיזציית תמונות לאתרים - דחיסה, המרה לפורמטים מודרניים, responsive images. מופעל כאשר המשתמש מבקש: 'דחיסת תמונות', 'תמונות כבדות', 'WebP', 'image optimization', 'lazy loading'."
author: AzriaSolutions
version: 1.0.0
---

# Azria Image Optimizer | אופטימיזציית תמונות

מדריך מקיף לאופטימיזציית תמונות לביצועי אתר מיטביים.

> פותח על ידי **AzriaSolutions** | תמיכה מלאה בעברית

## מתי להשתמש

- תמונות מאטות את טעינת האתר
- קבצי תמונה גדולים
- צורך בתמונות רספונסיביות
- המרה לפורמטים מודרניים
- Lighthouse מדווח על בעיות תמונות

## השוואת פורמטים

| פורמט | מתאים ל- | תמיכה בדפדפנים |
|-------|---------|-----------------|
| WebP | תמונות, גרפיקה | 97%+ |
| AVIF | תמונות (דחיסה הכי טובה) | 92%+ |
| SVG | אייקונים, לוגואים | 99%+ |
| PNG | שקיפות נדרשת | 100% |
| JPEG | תמונות (fallback) | 100% |

## יעדי דחיסה

| סוג תמונה | גודל יעד | איכות |
|-----------|----------|-------|
| תמונת Hero | < 200KB | 80-85% |
| תמונות ממוזערות | < 30KB | 75-80% |
| אייקונים | < 5KB | SVG |
| רקע | < 100KB | 70-80% |

## כלי שורת פקודה

```bash
# המרה ל-WebP
cwebp -q 80 input.jpg -o output.webp

# המרה ל-AVIF
npx avif --input="*.jpg" --output="./avif" --quality=65

# אופטימיזציית JPEG
npx imagemin images/*.jpg --out-dir=optimized --plugin=mozjpeg

# אופטימיזציית PNG
npx imagemin images/*.png --out-dir=optimized --plugin=pngquant

# יצירת גדלים רספונסיביים
npx sharp-cli resize 400,800,1200 --input hero.jpg --output hero-{width}.jpg
```

## יישום ב-HTML

### תמונות רספונסיביות
```html
<img
  src="image-800.jpg"
  srcset="
    image-400.jpg 400w,
    image-800.jpg 800w,
    image-1200.jpg 1200w"
  sizes="(max-width: 600px) 100vw, 50vw"
  alt="תיאור התמונה"
  loading="lazy"
  decoding="async"
  width="800"
  height="600">
```

### פורמט מודרני עם fallback
```html
<picture>
  <source srcset="image.avif" type="image/avif">
  <source srcset="image.webp" type="image/webp">
  <img src="image.jpg" alt="תיאור" loading="lazy">
</picture>
```

### Art Direction לגדלי מסך
```html
<picture>
  <source media="(min-width: 1024px)" srcset="desktop.webp">
  <source media="(min-width: 768px)" srcset="tablet.webp">
  <img src="mobile.webp" alt="תיאור">
</picture>
```

## Lazy Loading

### Native (מומלץ)
```html
<img src="photo.jpg" loading="lazy" alt="תמונה">
```

### Intersection Observer (מתקדם)
```javascript
const observer = new IntersectionObserver((entries) => {
  entries.forEach(entry => {
    if (entry.isIntersecting) {
      const img = entry.target;
      img.src = img.dataset.src;
      observer.unobserve(img);
    }
  });
});

document.querySelectorAll('img[data-src]').forEach(img => {
  observer.observe(img);
});
```

## שירותי CDN לתמונות

### Cloudinary
```html
<img src="https://res.cloudinary.com/demo/image/upload/w_400,f_auto,q_auto/sample.jpg">
```

### imgix
```html
<img src="https://assets.imgix.net/image.jpg?w=400&auto=format,compress">
```

## צ'קליסט

- [ ] כל התמונות דחוסות
- [ ] נוצרו גרסאות WebP/AVIF
- [ ] srcset מיושם
- [ ] lazy loading פעיל
- [ ] מאפייני width/height מוגדרים (מונע CLS)
- [ ] טקסט alt לכל תמונה
- [ ] תמונות hero נטענות מוקדם
- [ ] CDN מגיש תמונות

## טעויות נפוצות

| טעות | פתרון |
|------|-------|
| תמונות דסקטופ למובייל | השתמשו ב-srcset ו-sizes |
| חסרים width/height | תמיד לציין מידות |
| אין lazy loading | הוסיפו loading="lazy" |
| JPEG לשקיפות | השתמשו ב-PNG או WebP |
| תמונות hero ענקיות | דחסו והשתמשו ב-responsive |

---
**AzriaSolutions** | פתרונות דיגיטליים מתקדמים
