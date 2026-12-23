# 📊 Data Analysis Portfolio — Samuel Nwafor

**Junior Data Analyst | Microsoft Excel, SQL, PostgreSQL & Python (Jupyter Notebook / Anaconda)**  
📍 Abuja, Nigeria | 🌐 [Live Notion Portfolio](https://notion.site) | 🔗 [LinkedIn](https://linkedin.com)

---

## Featured Project: Banking & Loan Default Risk Analysis (`banking_loan_analysis.sql`)

### 🎯 Business Objective
Analyzed customer loan records across bank branches to evaluate overall portfolio exposure, compare default rates across income brackets, and flag high-risk active borrowers based on debt-to-income ratios.

### 🛠️ SQL & PostgreSQL Techniques Used
* **Schema & Relational Modeling:** `CREATE TABLE`, `PRIMARY KEY`, `FOREIGN KEY`
* **Multi-Table Analysis:** `INNER JOIN` combining customer demographics with loan performance
* **Segmentation & Metrics:** Conditional `CASE WHEN` income brackets, `GROUP BY`, `COUNT`, `SUM`, `AVG`, and `NULLIF` for safe ratio calculations

### 📈 Sample Query Output & Business Insights

| Income Bracket | Total Loans | Defaulted Loans | Default Rate (%) |
| :--- | :---: | :---: | :---: |
| **Low Income (< ₦150k)** | 120 | 27 | **22.50%** |
| **Middle Income (₦150k – ₦400k)** | 185 | 19 | **10.27%** |
| **High Income (> ₦400k)** | 95 | 4 | **4.21%** |

* **Key Finding 1:** Borrowers earning below ₦150,000/month exhibited a **22.5% default rate**—more than double that of middle-income borrowers.
* **Key Finding 2:** Flagging accounts with a **debt-to-income ratio above 3.0x** isolates high-risk loans early for proactive repayment restructuring.
