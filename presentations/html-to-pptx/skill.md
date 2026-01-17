---
name: azria-pptx-generator
description: "יצירת מצגות PowerPoint מקוד HTML עם תמיכה מלאה בעברית ו-RTL. מופעל כאשר המשתמש מבקש: 'צור מצגת', 'המר לפאוורפוינט', 'create presentation', 'generate PPTX', 'make slides'."
author: AzriaSolutions
version: 1.0.0
---

# Azria PPTX Generator | מחולל מצגות

יצירת מצגות PowerPoint (.pptx) מקוד HTML עם תמיכה מובנית בעברית ושפות RTL.

> פותח על ידי **AzriaSolutions** | תמיכה מלאה בעברית

## התקנה ראשונית

```bash
cd ~/.claude/skills/azria-pptx-generator && npm install
```

## שימוש מהיר

### המרה בסיסית:
```bash
node ~/.claude/skills/azria-pptx-generator/scripts/html-to-pptx.js input.html output.pptx
```

### מצגת בעברית (מומלץ):
```bash
node ~/.claude/skills/azria-pptx-generator/scripts/html-to-pptx.js document.html presentation.pptx --rtl --font=Heebo
```

### המרת אתר למצגת:
```bash
node ~/.claude/skills/azria-pptx-generator/scripts/html-to-pptx.js https://example.com slides.pptx
```

### עיצוב מורכב כתמונות:
```bash
node ~/.claude/skills/azria-pptx-generator/scripts/html-to-pptx.js design.html slides.pptx --mode=image
```

## מצבי המרה

| מצב | תיאור | מתאים ל- |
|-----|-------|----------|
| `text` | ניתוח HTML ויצירת אלמנטים נייטיביים | HTML פשוט, טקסט ניתן לעריכה |
| `image` | צילום מסך והטמעה כתמונות | עיצובים מורכבים, תוצאה מדויקת |
| `auto` | זיהוי אוטומטי | ברירת מחדל |

## אפשרויות

| פרמטר | תיאור | ברירת מחדל |
|-------|-------|------------|
| `--mode=<mode>` | text, image, auto | auto |
| `--rtl` | כיוון עברית/ערבית | זיהוי אוטומטי |
| `--title=<title>` | כותרת המצגת | אוטומטי |
| `--author=<author>` | שם היוצר | AzriaSolutions |
| `--layout=<layout>` | LAYOUT_16x9, LAYOUT_4x3 | LAYOUT_16x9 |
| `--font=<font>` | גופן ברירת מחדל | Heebo |
| `--font-size=<size>` | גודל גופן בנקודות | 18 |
| `--background=<color>` | צבע רקע (hex) | - |
| `--slide-per=<selector>` | פיצול שקופיות לפי CSS selector | - |

## דוגמאות מתקדמות

### מצגת עסקית בעברית:
```bash
node ~/.claude/skills/azria-pptx-generator/scripts/html-to-pptx.js report.html presentation.pptx --rtl --font=Heebo --author="AzriaSolutions"
```

### פיצול לפי סקשנים:
```bash
node ~/.claude/skills/azria-pptx-generator/scripts/html-to-pptx.js doc.html slides.pptx --slide-per=section
```

### עיצוב מותאם אישית:
```bash
node ~/.claude/skills/azria-pptx-generator/scripts/html-to-pptx.js doc.html slides.pptx --font=David --font-size=24 --background=F5F5F5
```

## טיפים לעבודה בעברית

1. השתמשו ב-`<html lang="he" dir="rtl">` בקובץ HTML
2. הוסיפו תמיד את הדגל `--rtl`
3. גופנים מומלצים: Heebo, David, Noto Sans Hebrew, Rubik
4. לעיצובים מורכבים השתמשו ב-`--mode=image`

## זיהוי אוטומטי של שקופיות

הכלי מזהה אוטומטית גבולות שקופיות:
- אלמנטי `<section>`
- אלמנטי `<article>`
- קלאס `.slide`
- אלמנטי `<hr>`

או השתמשו ב-`--slide-per=".my-slide"` לבחירה מותאמת.

---
**AzriaSolutions** | פתרונות דיגיטליים מתקדמים
