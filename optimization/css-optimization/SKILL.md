---
name: azria-css-optimizer
description: "אופטימיזציית CSS - הקטנת קבצים והסרת קוד מיותר. מופעל כאשר המשתמש מבקש: 'ייעול CSS', 'הסרת CSS לא בשימוש', 'CSS optimization', 'minify CSS', 'unused styles'."
author: AzriaSolutions
version: 1.0.0
---

# Azria CSS Optimizer | ייעול גליונות עיצוב

טכניקות להקטנת קבצי CSS, שיפור ביצועי רינדור ושמירה על קוד נקי.

> פותח על ידי **AzriaSolutions** | תמיכה מלאה בעברית

## מתי להשתמש

- קבצי CSS גדולים (> 50KB לא דחוס)
- הרבה כללי CSS לא בשימוש
- "מלחמות specificity" בקוד
- רינדור ראשוני איטי
- לפני העלאה לפרודקשן

## סיכום טכניקות

| טכניקה | השפעה | מאמץ |
|--------|-------|------|
| הסרת CSS לא בשימוש | גבוהה | בינוני |
| חילוץ Critical CSS | גבוהה | בינוני |
| Minification | בינונית | נמוך |
| הפחתת specificity | בינונית | גבוה |

## פקודות בדיקה

```bash
# הסרת CSS לא בשימוש
npx purgecss --css styles.css --content index.html --output purged.css

# בדיקת גודל קובץ
wc -c styles.css
gzip -c styles.css | wc -c
```

## טכניקות אופטימיזציה

### 1. הסרת CSS לא בשימוש

```javascript
// PostCSS עם PurgeCSS
module.exports = {
  plugins: [
    require('@fullhuman/postcss-purgecss')({
      content: ['./src/**/*.html', './src/**/*.js'],
      defaultExtractor: content => content.match(/[\w-/:]+(?<!:)/g) || []
    })
  ]
}
```

### 2. חילוץ Critical CSS

```javascript
const critical = require('critical');

critical.generate({
  base: 'dist/',
  src: 'index.html',
  target: 'index-critical.html',
  inline: true,
  width: 1300,
  height: 900
});
```

### 3. אופטימיזציית סלקטורים

```css
/* לא מומלץ: ספציפיות גבוהה מדי */
body div.container ul.nav li.nav-item a.nav-link { }

/* מומלץ: פשוט ושטוח */
.nav-link { }

/* לא מומלץ: סלקטורי ID */
#header .nav { }

/* מומלץ: סלקטורי class */
.header-nav { }
```

### 4. CSS Custom Properties

```css
:root {
  --color-primary: #3498db;
  --spacing: 8px;
  --radius: 4px;
}

.button {
  background: var(--color-primary);
  padding: calc(var(--spacing) * 2);
  border-radius: var(--radius);
}
```

## ארכיטקטורת CSS

### שיטת BEM
```css
.block { }
.block__element { }
.block--modifier { }

/* דוגמה */
.card { }
.card__header { }
.card--featured { }
```

### ארגון קבצים
```
styles/
  base/
    _reset.css
    _typography.css
  components/
    _buttons.css
    _cards.css
  utilities/
    _spacing.css
  main.css
```

## טעויות נפוצות

| טעות | פתרון |
|------|-------|
| שימוש יתר ב-!important | לתקן בעיות specificity |
| קינון עמוק (> 3 רמות) | לשטח סלקטורים |
| הצהרות כפולות | שימוש ב-custom properties |
| אין minification | להשתמש ב-cssnano |

## השפעה על ביצועים

- **Critical CSS**: הפחתה של 50-80% בחסימת render
- **PurgeCSS**: בדרך כלל מסיר 80-95% מ-CSS לא בשימוש
- **Minification**: הפחתה של 20-30%
- **Gzip**: הפחתה נוספת של 70-80%

---
**AzriaSolutions** | פתרונות דיגיטליים מתקדמים
