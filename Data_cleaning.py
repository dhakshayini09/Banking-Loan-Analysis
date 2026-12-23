import pandas as pd

df = pd.read_csv("Dataset/Train.csv")

print(df.head())
print("\nDataset Shape:", df.shape)
print("\nColumn Names:", df.columns)
print("\nMissing Values:")
print(df.isnull().sum())
# Handle missing categorical values
df["Gender"] = df["Gender"].fillna(df["Gender"].mode()[0])

df["Married"] = df["Married"].fillna(df["Married"].mode()[0])

df["Dependents"] = df["Dependents"].fillna(df["Dependents"].mode()[0])

df["Self_Employed"] = df["Self_Employed"].fillna(df["Self_Employed"].mode()[0])

# Handle missing numerical values
df["LoanAmount"] = df["LoanAmount"].fillna(df["LoanAmount"].median())

df["Loan_Amount_Term"] = df["Loan_Amount_Term"].fillna(df["Loan_Amount_Term"].mode()[0])

# Check remaining missing values
print("\nMissing Values After Cleaning:")
print(df.isnull().sum())
# Handle missing credit history
df["Credit_History"] = df["Credit_History"].fillna(-1)

# Check missing values again
print("\nFinal Missing Values:")
print(df.isnull().sum())
# Check duplicate rows
print("\nDuplicate Rows:", df.duplicated().sum())
# Save cleaned dataset
df.to_csv("Dataset/Cleaned_Loan_Data.csv", index=False)

print("\nCleaned dataset saved successfully!")