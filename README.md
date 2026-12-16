# Test Automation Assignment

Jeerapat Kangsarn

## ติดตั้ง

ต้องมี Python 3.10 ขึ้นไป และ Google Chrome

```bash
python -m venv .venv
source .venv/bin/activate        # Windows: .venv\Scripts\activate
pip install -r requirements.txt
```

ข้อ 4 ต้องมี Node.js, Android SDK และมือถือหรือ emulator (Android 14 ลงมา)

```bash
npm install -g appium
appium driver install uiautomator2
```

## วิธีรัน

ผลเทสต์ Robot ดูที่ `results/report.html`

### ข้อ 1 และข้อ 6

```bash
python assignment/q1_duplicate_items.py
python assignment/q6_simple_cipher.py
```

### ข้อ 2: Login

```bash
robot -i q2 -d results assignment

# แสดงหน้าจอ browser
robot -i q2 -v BROWSER:chrome -d results assignment
```

### ข้อ 3: API

```bash
robot -i q3 -d results assignment
```

### ข้อ 4: Minimal-Todo

ต่อมือถือหรือ emulator 1 เครื่อง (เช็กด้วย `adb devices`)

```bash
appium

# เปิดอีก terminal
robot -i q4 -d results assignment
```
