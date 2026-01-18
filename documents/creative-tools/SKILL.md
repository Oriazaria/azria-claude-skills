---
name: azria-creative-tools
description: "כלים יצירתיים - אומנות אלגוריתמית ויצירת אייקונים. מופעל כאשר המשתמש מבקש: 'favicon', 'אייקון', 'אומנות', 'generative art', 'p5.js', 'icons', 'app icon'."
author: AzriaSolutions
version: 1.0.0
---

# Azria Creative Tools | כלים יצירתיים

אומנות אלגוריתמית ויצירת אייקונים לאתרים ואפליקציות.

> פותח על ידי **AzriaSolutions** | תמיכה מלאה בעברית

---

## חלק 1: Web Asset Generator | יצירת אייקונים

### יכולות
- **Favicon** - כל הגדלים הנדרשים (16x16 עד 512x512)
- **Apple Touch Icons** - לאייפון ואייפד
- **Android Icons** - לאפליקציות ו-PWA
- **OG Images** - תמונות לרשתות חברתיות
- **manifest.json** - קובץ מניפסט אוטומטי

### מילות הפעלה
**עברית:** צור favicon, אייקון לאתר, אייקון לאפליקציה, תמונה לפייסבוק, OG image
**English:** favicon, app icon, generate icons, social media image, PWA icons

### גדלים שנוצרים
```
favicon.ico (multi-size)
favicon-16x16.png
favicon-32x32.png
apple-touch-icon.png (180x180)
android-chrome-192x192.png
android-chrome-512x512.png
og-image.png (1200x630)
```

### שימוש
```
צור לי את כל האייקונים לאתר מהלוגו הזה
הכן favicon ותמונת OG מהתמונה
```

---

## חלק 2: Algorithmic Art | אומנות אלגוריתמית

### יכולות
- **Flow Fields** - שדות זרימה אורגניים
- **Particle Systems** - מערכות חלקיקים
- **Fractals** - צורות פרקטליות
- **Geometric Patterns** - דפוסים גיאומטריים
- **Noise-based Art** - אומנות מבוססת רעש

### מילות הפעלה
**עברית:** אומנות גנרטיבית, ציור עם קוד, יצירה אלגוריתמית, פרקטל, דפוס
**English:** generative art, p5.js, algorithmic art, creative coding, fractal, pattern

### טכנולוגיות
- p5.js - ספריית JavaScript לאומנות
- Canvas API
- SVG גנרטיבי
- WebGL (למתקדמים)

### דוגמה - Flow Field
```javascript
function setup() {
  createCanvas(800, 600);
  background(15, 23, 42);
}

function draw() {
  for (let i = 0; i < 100; i++) {
    let x = random(width);
    let y = random(height);
    let angle = noise(x * 0.01, y * 0.01) * TWO_PI;

    stroke(43, 155, 138, 50);
    push();
    translate(x, y);
    rotate(angle);
    line(0, 0, 10, 0);
    pop();
  }
}
```

### דוגמה - Particle System
```javascript
class Particle {
  constructor() {
    this.pos = createVector(random(width), random(height));
    this.vel = p5.Vector.random2D();
    this.color = color(43, 155, 138);
  }

  update() {
    this.pos.add(this.vel);
    this.edges();
  }

  display() {
    noStroke();
    fill(this.color);
    circle(this.pos.x, this.pos.y, 5);
  }
}
```

---

## דרישות

### Web Assets
- ImageMagick או Sharp (Node.js)
- לא נדרש API Key

### Algorithmic Art
- p5.js (CDN או npm)
- לא נדרש API Key

---
**AzriaSolutions** | פתרונות דיגיטליים מתקדמים
