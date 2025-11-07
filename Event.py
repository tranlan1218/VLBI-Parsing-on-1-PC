import re
import sqlite3
import pandas as pd
import os

# ============================
# CONFIG
# ============================
log_file = r"F:\0. VLBI\GigaLane log\monitor\log\monitor.log-2025-10-30.1"
db_path = r"C:\Users\Lan Tran\PyCharmMiscProject\VLBI.test1.db"

# ============================
# STEP 1: Read log file
# ============================
try:
    with open(log_file, "r", encoding="CP949", errors="replace") as f:
        lines = f.readlines()
except:
    with open(log_file, "r", encoding="EUC-KR", errors="replace") as f:
        lines = f.readlines()

# ============================
# STEP 2: Regex to capture ANY log entry (WARN, DEBUG, ERROR)
# ============================
event_pattern = re.compile(
    r'^(?P<datetime>\d{4}-\d{2}-\d{2}\s+\d{2}:\d{2}:\d{2}),(?P<code>\d{3})\s+'
    r'\[(?P<thread_id>\d+)\]\s+(?P<level>WARN|DEBUG|ERROR)\s*-+\s*(?P<message>.*)',
    re.IGNORECASE
)

# ============================
# STEP 3: Extract events
# ============================
event_rows = []

for line in lines:
    line = line.strip()
    m = event_pattern.match(line)
    if m:
        event_rows.append(m.groupdict())

# ============================
# STEP 4: Insert into SQLite
# ============================
table_name = "Event"

conn = sqlite3.connect(db_path)
print(f"Connected to DB: {db_path}")

# Create Event table
create_table_sql = f"""
CREATE TABLE IF NOT EXISTS {table_name} (
    datetime TEXT,
    code TEXT,
    thread_id TEXT,
    level TEXT,
    message TEXT
);
"""

conn.execute(f"DROP TABLE IF EXISTS {table_name}")
conn.execute(create_table_sql)
conn.commit()

# Insert data
if event_rows:
    df = pd.DataFrame(event_rows)
    df.to_sql(table_name, conn, if_exists="append", index=False)
    print(f"✅ Inserted {len(df)} event rows into {table_name}")
else:
    print("⚠ No WARN/DEBUG/ERROR rows found.")

conn.close()
print("🎉 Event table extraction complete!")
