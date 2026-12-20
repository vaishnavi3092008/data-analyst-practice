import pandas as pd
from io import StringIO

text = """Name,City,Product,Sales
Riya,Pune,Laptop,45000
Amit,Mumbai,Phone,20000
Sneha,Pune,Phone,22000
Rahul,Nagpur,Laptop,48000
Pooja,Mumbai,Tablet,15000
Kunal,Pune,Laptop,46000
Kunal,Pune,Laptop,46000
Neha,Nashik,Tablet,"""

df = pd.read_csv(StringIO(text))

# Check problems
print(df.isnull().sum())
print(df.duplicated().sum())
print(df.groupby("City")["Sales"].sum())

# Clean the data
df = df.drop_duplicates()
df["Sales"] = df["Sales"].fillna(0)
print(df.groupby("City")["Sales"].sum())