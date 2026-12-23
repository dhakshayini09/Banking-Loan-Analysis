import csv
from pathlib import Path

base = Path(r"C:\Banking_loan_analysis")
csv_file = base / "Dataset" / "Cleaned_Loan_Data.csv"
sql_file = base / "SQL" / "import_data.sql"

with open(csv_file, newline="", encoding="utf-8-sig") as f:
    reader = csv.DictReader(f)
    columns = reader.fieldnames
    rows = list(reader)

with open(sql_file, "w", encoding="utf-8") as f:
    f.write("USE banking_loan_analysis;\n")

    for row in rows:
        values = []
        for col in columns:
            value = row[col]
            if value is None or value == "":
                values.append("NULL")
            else:
                hex_value = value.encode("utf-8").hex()
                values.append(f"CONVERT(X'{hex_value}' USING utf8mb4)")

        cols = ", ".join(f"`{c}`" for c in columns)
        vals = ", ".join(values)

        f.write(f"INSERT INTO loan_data ({cols}) VALUES ({vals});\n")

print("SQL file created successfully!")
print("Total records:", len(rows))
print("Saved at:", sql_file)