import pandas as pd
import mysql.connector
from datetime import datetime

# Load dataset
df = pd.read_csv("data.csv", encoding="ISO-8859-1")

# Convert InvoiceDate to proper datetime format
df['InvoiceDate'] = pd.to_datetime(df['InvoiceDate'], format='%m/%d/%Y %H:%M')

# Connect to MySQL
conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="1234",
    database="ecommerce"
)
cursor = conn.cursor()

# Insert row by row
for _, row in df.iterrows():
    sql = """INSERT INTO transactions 
             (InvoiceNo, StockCode, Description, Quantity, InvoiceDate, UnitPrice, CustomerID, Country) 
             VALUES (%s,%s,%s,%s,%s,%s,%s,%s)"""
    values = (
        str(row['InvoiceNo']),
        str(row['StockCode']),
        str(row['Description']),
        int(row['Quantity']),
        row['InvoiceDate'].strftime('%Y-%m-%d %H:%M:%S'),  # convert to MySQL format
        float(row['UnitPrice']),
        str(row['CustomerID']) if not pd.isnull(row['CustomerID']) else None,
        str(row['Country'])
    )
    cursor.execute(sql, values)

conn.commit()
cursor.close()
conn.close()
