---
name: azria-document-tools
description: "יצירת מסמכים מקצועיים - Word, PDF, Excel. מופעל כאשר המשתמש מבקש: 'צור מסמך', 'דוח', 'Word', 'PDF', 'Excel', 'create document', 'docx', 'xlsx', 'report', 'spreadsheet'."
author: AzriaSolutions
version: 1.0.0
---

# Azria Document Tools | כלי מסמכים

יצירה ועריכה של מסמכים מקצועיים - Word, PDF ו-Excel.

> פותח על ידי **AzriaSolutions** | תמיכה מלאה בעברית

## יכולות

### Word (DOCX)
- יצירת מסמכי Word מקצועיים
- פורמט: כותרות, פסקאות, רשימות
- טבלאות ותמונות
- סגנונות ועיצוב
- תמיכה מלאה ב-RTL עברית

### PDF
- יצירת קבצי PDF
- חילוץ טקסט מ-PDF קיים
- מיזוג מספר קבצי PDF
- פיצול PDF לדפים בודדים
- המרה מפורמטים אחרים

### Excel (XLSX)
- יצירת גיליונות עם נתונים
- נוסחאות וחישובים אוטומטיים
- עיצוב תאים וגבולות
- גרפים ותרשימים
- ניתוח נתונים

## מילות הפעלה

### עברית
- צור מסמך וורד
- כתוב דוח
- הכן מצגת
- צור PDF
- חלץ טקסט מPDF
- מזג קבצי PDF
- צור אקסל
- טבלת נתונים
- דוח אקסל
- גיליון אלקטרוני

### English
- create word document
- write report
- generate docx
- create pdf
- extract from pdf
- merge pdf files
- create excel
- spreadsheet
- xlsx file
- data report

## שימוש

### יצירת Word
```
צור לי מסמך Word עם:
- כותרת ראשית
- 3 פסקאות תוכן
- טבלה עם נתונים
```

### יצירת PDF
```
צור PDF מהמסמך הזה
המר את הטקסט ל-PDF מעוצב
```

### יצירת Excel
```
צור גיליון Excel עם:
- עמודות: שם, כמות, מחיר, סה"כ
- נוסחה לחישוב סה"כ
- עיצוב מקצועי
```

## דרישות טכניות

- Node.js עם חבילות: docx, pdfkit, exceljs
- או Python עם: python-docx, reportlab, openpyxl
- אין צורך ב-API Key

## דוגמאות

### דוח מכירות חודשי
```javascript
// יצירת דוח Word
const doc = new Document({
  sections: [{
    properties: { textDirection: TextDirection.RIGHT_TO_LEFT },
    children: [
      new Paragraph({ text: "דוח מכירות - ינואר 2025" }),
      // ...תוכן הדוח
    ]
  }]
});
```

---
**AzriaSolutions** | פתרונות דיגיטליים מתקדמים
