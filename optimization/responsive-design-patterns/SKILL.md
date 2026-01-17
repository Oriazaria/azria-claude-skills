---
name: azria-responsive-design
description: "עיצוב רספונסיבי ו-Mobile-First - התאמה לכל גודל מסך. מופעל כאשר המשתמש מבקש: 'רספונסיבי', 'התאמה למובייל', 'responsive design', 'mobile friendly', 'breakpoints'."
author: AzriaSolutions
version: 1.0.0
---

# Azria Responsive Design | עיצוב רספונסיבי

תבניות עיצוב רספונסיבי מודרניות עם CSS Grid, Flexbox ו-Container Queries.

> פותח על ידי **AzriaSolutions** | תמיכה מלאה בעברית

## עקרונות יסוד

1. **Mobile-First** - התחילו מהמסך הקטן ושפרו למעלה
2. **Fluid** - השתמשו ביחידות יחסיות, הימנעו מרוחב קבוע
3. **Content-Driven** - breakpoints לפי התוכן, לא לפי מכשירים
4. **Progressive** - פונקציונליות בסיסית בכל המכשירים

## אסטרטגיית Breakpoints

### נקודות שבירה סטנדרטיות
```css
/* Mobile-first - סגנונות בסיס למובייל */

/* טאבלט */
@media (min-width: 768px) { }

/* דסקטופ */
@media (min-width: 1024px) { }

/* דסקטופ גדול */
@media (min-width: 1440px) { }
```

### משתני CSS
```css
:root {
  --container-sm: 640px;
  --container-md: 768px;
  --container-lg: 1024px;
  --container-xl: 1280px;
}
```

## תבניות פריסה

### 1. גריד רספונסיבי (Auto-fit)
```css
.grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 1.5rem;
}
```

### 2. פריסה עם סיידבר
```css
.with-sidebar {
  display: grid;
  grid-template-columns: 1fr;
  gap: 1rem;
}

@media (min-width: 768px) {
  .with-sidebar {
    grid-template-columns: 250px 1fr;
  }
}
```

### 3. Stack to Row
```css
.stack-to-row {
  display: flex;
  flex-direction: column;
  gap: 1rem;
}

@media (min-width: 640px) {
  .stack-to-row {
    flex-direction: row;
  }
}
```

## טיפוגרפיה נזילה

### פונקציית Clamp
```css
/* גודל גופן נזיל: מינימום 1rem, מועדף 2.5vw, מקסימום 2rem */
h1 {
  font-size: clamp(1.5rem, 4vw + 1rem, 3rem);
}

/* טקסט גוף */
body {
  font-size: clamp(1rem, 0.5vw + 0.875rem, 1.125rem);
}
```

### סולם טיפוגרפי
```css
:root {
  --step-0: clamp(1rem, 0.5vw + 0.875rem, 1.125rem);
  --step-1: clamp(1.25rem, 1vw + 1rem, 1.5rem);
  --step-2: clamp(1.5rem, 1.5vw + 1.125rem, 2rem);
  --step-3: clamp(2rem, 2vw + 1.5rem, 3rem);
}

h1 { font-size: var(--step-3); }
h2 { font-size: var(--step-2); }
h3 { font-size: var(--step-1); }
p { font-size: var(--step-0); }
```

## Container Queries

```css
.card-container {
  container-type: inline-size;
}

.card {
  display: grid;
  gap: 1rem;
}

@container (min-width: 400px) {
  .card {
    grid-template-columns: 150px 1fr;
  }
}

@container (min-width: 600px) {
  .card {
    grid-template-columns: 200px 1fr auto;
  }
}
```

## ניווט רספונסיבי

```css
.nav {
  display: none;
}

.nav.open {
  display: flex;
  flex-direction: column;
  position: fixed;
  inset: 0;
  background: white;
  padding: 2rem;
}

@media (min-width: 768px) {
  .nav {
    display: flex;
    flex-direction: row;
    position: static;
    background: none;
    padding: 0;
  }

  .menu-toggle {
    display: none;
  }
}
```

## מרווחים נזילים

```css
:root {
  --space-xs: clamp(0.5rem, 1vw, 0.75rem);
  --space-sm: clamp(0.75rem, 1.5vw, 1rem);
  --space-md: clamp(1rem, 2vw, 1.5rem);
  --space-lg: clamp(1.5rem, 3vw, 2.5rem);
  --space-xl: clamp(2rem, 5vw, 4rem);
}

.section {
  padding: var(--space-xl) var(--space-md);
}
```

## תמונות רספונסיביות

```html
<picture>
  <source media="(min-width: 1024px)" srcset="large.webp">
  <source media="(min-width: 640px)" srcset="medium.webp">
  <img src="small.webp" alt="תמונה רספונסיבית">
</picture>
```

```css
img {
  max-width: 100%;
  height: auto;
  display: block;
}
```

## צ'קליסט בדיקות

- [ ] בדקו במכשירים אמיתיים (לא רק resize)
- [ ] בדקו אינטראקציות מגע
- [ ] ודאו שהטקסט קריא בכל הגדלים
- [ ] בדקו אזורי לחיצה (מינימום 44px)
- [ ] בדקו ניווט במקלדת
- [ ] ודאו שתמונות מותאמות
- [ ] בדקו בשני הכיוונים (portrait/landscape)

## טעויות נפוצות

| טעות | פתרון |
|------|-------|
| Media queries Desktop-first | השתמשו ב-min-width (mobile-first) |
| רוחב קבוע בפיקסלים | השתמשו ב-%, rem או clamp() |
| הסתרת תוכן במובייל | ארגנו מחדש, אל תסתירו |
| יותר מדי breakpoints | תנו לתוכן לקבוע את ה-breakpoints |
| לא בודקים במכשירים אמיתיים | בדקו בטלפונים וטאבלטים אמיתיים |

---
**AzriaSolutions** | פתרונות דיגיטליים מתקדמים
