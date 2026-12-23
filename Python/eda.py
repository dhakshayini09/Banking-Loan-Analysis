import pandas as pd

df = pd.read_csv("Dataset/Cleaned_Loan_Data.csv")

print("Total Applications:", len(df))

print("\nLoan Status Count:")
print(df["Loan_Status"].value_counts())

print("\nAverage Loan Amount:", df["LoanAmount"].mean())

print("\nAverage Applicant Income:", df["ApplicantIncome"].mean())

print("\nApproval Percentage:")
print(df["Loan_Status"].value_counts(normalize=True) * 100)
print("\nLoan Status by Credit History:")

print(pd.crosstab(df["Credit_History"], df["Loan_Status"]))
print("\nApproval Percentage by Credit History:")

print(pd.crosstab(
    df["Credit_History"],
    df["Loan_Status"],
    normalize="index"
) * 100)
print("\nLoan Approval by Education:")
print(pd.crosstab(df["Education"], df["Loan_Status"]))

print("\nApproval Percentage by Education:")
print(pd.crosstab(
    df["Education"],
    df["Loan_Status"],
    normalize="index"
) * 100)
# Income vs Loan Approval

print("\nAverage Income by Loan Status:")

print(df.groupby("Loan_Status")[["ApplicantIncome", "CoapplicantIncome"]].mean())
# Loan Amount vs Loan Approval

print("\nAverage Loan Amount by Loan Status:")

print(df.groupby("Loan_Status")["LoanAmount"].mean())
# Property Area vs Loan Approval

print("\nApproval Percentage by Property Area:")

print(pd.crosstab(
    df["Property_Area"],
    df["Loan_Status"],
    normalize="index"
) * 100)
# Self-Employment vs Loan Approval

print("\nApproval Percentage by Self Employment:")

print(pd.crosstab(
    df["Self_Employed"],
    df["Loan_Status"],
    normalize="index"
) * 100)
# Marital Status vs Loan Approval

print("\nApproval Percentage by Marital Status:")

print(pd.crosstab(
    df["Married"],
    df["Loan_Status"],
    normalize="index"
) * 100)
# Loan Term vs Loan Approval

print("\nApproval Percentage by Loan Term:")

print(pd.crosstab(
    df["Loan_Amount_Term"],
    df["Loan_Status"],
    normalize="index"
) * 100)
# Number of applications by loan term

print("\nLoan Applications by Loan Term:")

print(df["Loan_Amount_Term"].value_counts().sort_index())
