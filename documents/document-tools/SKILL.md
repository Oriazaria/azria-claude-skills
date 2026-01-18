---
name: document-tools
description: "יצירת מסמכים מקצועיים - Word, PDF, Excel, PowerPoint עם גרפים. מופעל כאשר המשתמש מבקש: 'צור מסמך', 'דוח', 'Word', 'PDF', 'Excel', 'create document', 'docx', 'xlsx', 'report', 'spreadsheet', 'PowerPoint', 'מצגת', 'גרפים', 'charts'."
author: AzriaSolutions
version: 2.0.0
---

# Azria Document Tools | כלי מסמכים

יצירה ועריכה של מסמכים מקצועיים - Word, PDF, Excel ו-PowerPoint עם גרפים.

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

### Excel (XLSX)
- יצירת גיליונות עם נתונים
- נוסחאות וחישובים אוטומטיים
- **גרפים מקוריים** (Pie, Bar, Column) מחוברים לנתונים
- עיצוב תאים וגבולות
- ניתוח נתונים ודשבורדים

### PowerPoint (PPTX)
- מצגות מקצועיות עם עיצוב מודרני
- **גרפים אינטראקטיביים** (Pie, Bar, Doughnut, Column)
- KPI Cards ודשבורדים
- תמיכה מלאה ב-RTL עברית
- עיצובים מרובים באותה מצגת

### HTML Charts
- גרפים אינטראקטיביים עם D3.js
- עיגולי התקדמות (Progress Circles)
- פסי התקדמות
- אנימציות וגרדיאנטים
- מותאם להעתקה לשקופיות

## מילות הפעלה

### עברית
- צור מסמך וורד / דוח
- צור PDF / המר ל-PDF
- צור אקסל / גיליון / טבלה
- **צור מצגת / PowerPoint**
- **צור גרפים / תרשימים**
- דשבורד / דוח ביצועים
- יעד מול ביצוע

### English
- create word document / report
- create pdf / merge pdf
- create excel / spreadsheet
- **create presentation / PowerPoint / pptx**
- **create charts / graphs**
- dashboard / performance report
- target vs actual

## שימוש

### יצירת Excel עם גרפים מחוברים
```javascript
const ExcelJS = require('exceljs');
// או בפייתון:
// from openpyxl import Workbook
// from openpyxl.chart import PieChart, BarChart

const workbook = new ExcelJS.Workbook();
const sheet = workbook.addWorksheet('נתונים');
// הגרפים מחוברים לנתונים - שינוי נתון מעדכן את הגרף
```

### יצירת PowerPoint עם גרפים
```javascript
const pptxgen = require('pptxgenjs');
const pptx = new pptxgen();

slide.addChart(pptx.ChartType.pie, [{
    name: 'נתונים',
    labels: ['קטגוריה א', 'קטגוריה ב'],
    values: [60, 40]
}], {
    x: 1, y: 1, w: 6, h: 4,
    showPercent: true,
    chartColors: ['2B9B8A', '3B82F6']
});
```

### יצירת HTML Dashboard
```html
<script src="https://d3js.org/d3.v7.min.js"></script>
<!-- גרפים אינטראקטיביים עם אנימציות -->
```

## פורמטים זמינים לגרפים

| סוג | Excel | PowerPoint | HTML |
|-----|-------|------------|------|
| Pie (עוגה) | ✓ | ✓ | ✓ |
| Bar (עמודות אופקיות) | ✓ | ✓ | ✓ |
| Column (עמודות אנכיות) | ✓ | ✓ | ✓ |
| Doughnut (דונאט) | ✓ | ✓ | ✓ |
| Progress Circles | - | ✓ | ✓ |
| KPI Cards | - | ✓ | ✓ |

## דרישות טכניות

### Node.js
```bash
npm install exceljs pptxgenjs docx
```

### Python (לגרפים מקוריים באקסל)
```bash
pip install openpyxl python-pptx python-docx
```

- **אין צורך ב-API Key**

## דוגמאות שימוש

### דוח ביצועים עם 5 פורמטים
```
צור לי דוח ביצועים עם:
- גרף עמודות (יעד מול ביצוע)
- עיגולי התקדמות
- פסים אופקיים
- כרטיסיות
- טבלת השוואה
```

### Excel עם גרפים מחוברים
```
צור אקסל עם נתונים וגרפים שמתעדכנים אוטומטית
```

### מצגת מקצועית
```
צור מצגת PowerPoint עם גרפים מהנתונים האלה
```

---
**AzriaSolutions** | פתרונות דיגיטליים מתקדמים
