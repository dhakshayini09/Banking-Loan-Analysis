import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

# Load cleaned dataset
df = pd.read_csv("Dataset/Cleaned_Loan_Data.csv")

sns.set_theme(style="whitegrid")

# 1. Loan Approval Distribution
plt.figure(figsize=(7, 5))
sns.countplot(data=df, x="Loan_Status")
plt.title("Loan Approval Distribution")
plt.xlabel("Loan Status")
plt.ylabel("Number of Applications")
plt.show()

# 2. Credit History vs Loan Approval
plt.figure(figsize=(8, 5))
sns.countplot(data=df, x="Credit_History", hue="Loan_Status")
plt.title("Credit History vs Loan Approval")
plt.xlabel("Credit History")
plt.ylabel("Number of Applications")
plt.show()

# 3. Education vs Loan Approval
plt.figure(figsize=(8, 5))
sns.countplot(data=df, x="Education", hue="Loan_Status")
plt.title("Education vs Loan Approval")
plt.xlabel("Education")
plt.ylabel("Number of Applications")
plt.show()

# 4. Property Area vs Loan Approval
plt.figure(figsize=(8, 5))
sns.countplot(data=df, x="Property_Area", hue="Loan_Status")
plt.title("Property Area vs Loan Approval")
plt.xlabel("Property Area")
plt.ylabel("Number of Applications")
plt.show()

# 5. Applicant Income Distribution
plt.figure(figsize=(8, 5))
sns.histplot(data=df, x="ApplicantIncome", bins=30, kde=True)
plt.title("Applicant Income Distribution")
plt.xlabel("Applicant Income")
plt.ylabel("Frequency")
plt.show()

# 6. Loan Amount Distribution
plt.figure(figsize=(8, 5))
sns.histplot(data=df, x="LoanAmount", bins=30, kde=True)
plt.title("Loan Amount Distribution")
plt.xlabel("Loan Amount")
plt.ylabel("Frequency")
plt.show()

# 7. Loan Amount vs Loan Status
plt.figure(figsize=(8, 5))
sns.boxplot(data=df, x="Loan_Status", y="LoanAmount")
plt.title("Loan Amount vs Loan Status")
plt.xlabel("Loan Status")
plt.ylabel("Loan Amount")
plt.show()

# 8. Self Employment vs Loan Approval
plt.figure(figsize=(8, 5))
sns.countplot(data=df, x="Self_Employed", hue="Loan_Status")
plt.title("Self Employment vs Loan Approval")
plt.show()

# 9. Marital Status vs Loan Approval
plt.figure(figsize=(8, 5))
sns.countplot(data=df, x="Married", hue="Loan_Status")
plt.title("Marital Status vs Loan Approval")
plt.show()

# 10. Loan Term Distribution
plt.figure(figsize=(10, 5))
sns.countplot(data=df, x="Loan_Amount_Term")
plt.title("Loan Term Distribution")
plt.xlabel("Loan Term (Months)")
plt.xticks(rotation=45)
plt.show()

# 11. Correlation Heatmap
plt.figure(figsize=(10, 6))

numeric_df = df.select_dtypes(include="number")

sns.heatmap(
    numeric_df.corr(),
    annot=True,
    cmap="coolwarm",
    fmt=".2f"
)

plt.title("Correlation Heatmap")
plt.tight_layout()
plt.show()