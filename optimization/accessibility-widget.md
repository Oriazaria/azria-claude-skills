---
name: azria-accessibility
description: "תוסף נגישות מלא בעברית עם תמיכה ב-RTL. מופעל כאשר המשתמש מבקש: 'נגישות', 'תוסף נגישות', 'accessibility widget', 'a11y', 'WCAG'."
author: AzriaSolutions
version: 1.0.0
---

# Azria Accessibility Widget | תוסף נגישות

תוסף נגישות מקיף בעברית עם אפשרות הסתרה ל-24 שעות (בהתאם לחוק הישראלי).

> פותח על ידי **AzriaSolutions** | תמיכה מלאה בעברית

## תכונות

### התאמות תצוגה
- ניגודיות גבוהה
- היפוך צבעים
- גווני אפור
- רקע בהיר
- רקע כהה
- עצירת אנימציות

### הדגשות
- הדגשת קישורים
- הדגשת כותרות
- הדגשת פוקוס

### עזרים
- סמן גדול
- סרגל קריאה
- פונט ידידותי לדיסלקציה
- הסתרת תמונות

### טקסט
- גודל גופן (5 רמות)
- ריווח טקסט (3 רמות)

### הסתרה
- כפתור X להסתרת הווידג'ט ל-24 שעות
- מופיע מחדש אוטומטית אחרי 24 שעות

## התקנה

### שלב 1: יצירת קובץ CSS
צרו קובץ `accessibility-widget.css` עם הסגנונות של הווידג'ט.

### שלב 2: יצירת קובץ JavaScript
צרו קובץ `accessibility-widget.js` עם הלוגיקה של הווידג'ט.

### שלב 3: הוספה ל-HTML
```html
<link rel="stylesheet" href="accessibility-widget.css">
<script src="accessibility-widget.js"></script>
```

## התאמה אישית

### שינוי צבעי הווידג'ט
```css
.accessibility-toggle {
  background: linear-gradient(135deg, #2b9b8a 0%, #1e40af 100%);
}
```

### שינוי מיקום (ימין במקום שמאל)
```css
.accessibility-toggle-container {
  right: 20px;
  left: auto;
}
.accessibility-panel {
  right: 20px;
  left: auto;
}
```

## נקודות טכניות

- פילטרים (contrast, invert, grayscale) מוחלים על wrapper div כדי לא להשפיע על הווידג'ט עצמו
- העדפות נשמרות ב-localStorage
- רספונסיבי מלא למובייל
- כל הטקסט בעברית (כיוון RTL)
- נגיש עם תוויות ARIA מתאימות
- תואם לחוק הנגישות הישראלי

## תאימות

- Chrome, Firefox, Safari, Edge (גרסאות אחרונות)
- iOS Safari, Chrome Mobile
- תמיכה מלאה ב-RTL

---
**AzriaSolutions** | פתרונות דיגיטליים מתקדמים
