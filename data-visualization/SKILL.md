---
name: azria-data-visualization
description: "ויזואליזציית נתונים עם D3.js - גרפים ותרשימים אינטראקטיביים. מופעל כאשר המשתמש מבקש: 'צור גרף', 'תרשים', 'ויזואליזציה', 'chart', 'd3', 'graph', 'data visualization'."
author: AzriaSolutions
version: 1.0.0
---

# Azria Data Visualization | ויזואליזציית נתונים

יצירת גרפים ותרשימים אינטראקטיביים עם D3.js.

> פותח על ידי **AzriaSolutions** | תמיכה מלאה בעברית

## יכולות

### סוגי גרפים
- **עמודות (Bar Chart)** - השוואת קטגוריות
- **עוגה (Pie Chart)** - התפלגות אחוזים
- **דונאט (Donut Chart)** - עוגה עם חלל מרכזי
- **קו (Line Chart)** - מגמות לאורך זמן
- **אזור (Area Chart)** - נפח לאורך זמן
- **פיזור (Scatter Plot)** - קורלציות
- **מפת חום (Heatmap)** - צפיפות נתונים

### תכונות
- אנימציות חלקות
- Tooltips אינטראקטיביים
- רספונסיבי מלא
- תמיכה ב-RTL
- צבעים מותאמים אישית
- ייצוא ל-SVG/PNG

## מילות הפעלה

### עברית
- צור גרף
- תרשים עמודות
- גרף עוגה
- ויזואליזציה של נתונים
- גרף אינטראקטיבי
- דשבורד
- הצג נתונים בגרף
- תרשים קווי

### English
- create chart
- bar chart
- pie chart
- line graph
- d3 visualization
- interactive graph
- dashboard chart
- data visualization

## שימוש בסיסי

### גרף עמודות
```javascript
const data = [
  { label: "ינואר", value: 45000 },
  { label: "פברואר", value: 52000 },
  { label: "מרץ", value: 48000 }
];

// D3.js יצור גרף עמודות אנימציוני
```

### גרף עוגה
```javascript
const data = [
  { label: "מוצר A", value: 35 },
  { label: "מוצר B", value: 25 },
  { label: "מוצר C", value: 40 }
];

// D3.js יצור גרף עוגה עם tooltips
```

## הנחיות עיצוב

### צבעים מומלצים (AzriaSolutions)
```javascript
const colors = [
  "#2b9b8a", // Teal (primary)
  "#3b82f6", // Blue
  "#8b5cf6", // Purple
  "#f59e0b", // Amber
  "#ef4444", // Red
  "#10b981"  // Emerald
];
```

### RTL Support
```javascript
const svg = d3.select("#chart")
  .attr("direction", "rtl");
```

## דרישות

- D3.js v7 (CDN או npm)
- לא נדרש API Key
- עובד בכל דפדפן מודרני

## דוגמה מלאה

```html
<script src="https://d3js.org/d3.v7.min.js"></script>
<div id="chart"></div>

<script>
const data = [...];
const svg = d3.select("#chart")
  .append("svg")
  .attr("width", 400)
  .attr("height", 300);

// ... קוד הגרף
</script>
```

---
**AzriaSolutions** | פתרונות דיגיטליים מתקדמים
