---
name: azria-image-creator
description: "יצירת תמונות ופוסטרים עם AI באמצעות Google Gemini. מופעל כאשר המשתמש מבקש: 'צור תמונה', 'עיצוב פוסטר', 'create image', 'generate poster', 'AI image'."
author: AzriaSolutions
version: 1.0.0
---

# Azria Image Creator | מחולל תמונות AI

יצירת תמונות ופוסטרים באמצעות Google Gemini עם תמיכה בעברית ו-RTL.

> פותח על ידי **AzriaSolutions** | תמיכה מלאה בעברית

## התחלה מהירה

```bash
cd ~/.claude/skills/azria-image-creator/scripts

# יצירה בסיסית (3:2 אופקי - ברירת מחדל)
npx ts-node generate_poster.ts "עיר עתידנית בשקיעה"

# עם יחס גובה-רוחב
npx ts-node generate_poster.ts --aspect 16:9 "באנר לאתר"
npx ts-node generate_poster.ts -a 9:16 "סטורי לאינסטגרם"

# עם תמונת רפרנס
npx ts-node generate_poster.ts --assets "logo.png" "באנר עם הלוגו שלנו"
```

## יחסי גובה-רוחב

**חשוב:** להשתמש ב-3:2 כברירת מחדל אלא אם המשתמש מבקש אחרת.

| יחס | שימוש |
|-----|-------|
| `3:2` | אופקי **(ברירת מחדל)** |
| `1:1` | ריבוע - אינסטגרם, תמונת פרופיל |
| `2:3` | אנכי - Pinterest, פוסטרים |
| `16:9` | רחב - YouTube, headers |
| `9:16` | גבוה - Stories, Reels, TikTok |

```bash
npx ts-node generate_poster.ts --aspect 1:1 "תמונת פרופיל"
npx ts-node generate_poster.ts -a 9:16 "סטורי"
```

## שימוש בתמונות רפרנס

```bash
# תמונה בודדת
npx ts-node generate_poster.ts --assets "/path/to/image.jpg" "הפרומפט שלך"

# מספר תמונות
npx ts-node generate_poster.ts --assets "/path/a.jpg,/path/b.png" "שלב את שני הסגנונות"
```

**פורמטים נתמכים:** `.jpg`, `.jpeg`, `.png`, `.webp`, `.gif`

## שמירה לגלריה

שמירת תוצאות מוצלחות לשימוש עתידי:

```bash
npx ts-node generate_poster.ts --save-to-gallery "my-style" "הפרומפט"
```

## הגדרת API

צרו קובץ `scripts/.env`:
```
GEMINI_API_KEY=your_api_key_here
```

## יצירת תמונות בעברית

**חשוב מאוד!** כאשר יוצרים תמונות עם טקסט בעברית, יש להוסיף לפרומפט:

```
קריטי: כל הטקסט חייב להיות בעברית.
קריטי: כיוון הפריסה הוא RTL (ימין לשמאל).
הזרימה, סדר הקריאה והיררכיה הויזואלית חייבים להיות מימין לשמאל.
```

### דוגמאות בעברית:

```bash
# פוסטר שיווקי
npx ts-node generate_poster.ts "פוסטר שיווקי לקמפיין קיץ 2025. כותרת: הנחות ענק! טקסט: עד 50% הנחה על כל המוצרים. קריטי: כל הטקסט בעברית, כיוון RTL."

# באנר לאתר
npx ts-node generate_poster.ts --aspect 16:9 "באנר מודרני לחברת הייטק. כותרת: פתרונות דיגיטליים. צבעים: כחול וירוק טורקיז. קריטי: טקסט בעברית, RTL."
```

## פלט

- קבצים נשמרים כ-`poster_0.jpg`, `poster_1.jpg` וכו'
- יחס גובה-רוחב: ניתן להגדרה (ברירת מחדל 3:2)
- איכות: 1K (1024px בצד הארוך)

## טיפים ליצירה מוצלחת

1. **היו ספציפיים** - תארו בדיוק מה אתם רוצים
2. **צבעים** - ציינו צבעים ספציפיים או פלטה
3. **סגנון** - ציינו סגנון (מינימליסטי, תלת-ממדי, שטוח, צילומי)
4. **עברית** - תמיד הוסיפו את ההנחיות ל-RTL

---
**AzriaSolutions** | פתרונות דיגיטליים מתקדמים
