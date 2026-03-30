# Financial Transaction Analysis & Fraud Detection (SQL)

## Overview

This project analyzes over 6.3 million financial transactions using SQL to understand transaction behavior and identify patterns associated with fraudulent activity.

The analysis focuses on transaction distribution, monetary flow, and fraud detection to support financial risk management.


## Objectives

* Analyze transaction patterns across different transaction types
* Identify high-value financial channels
* Detect and understand fraud behavior
* Provide insights for risk monitoring and prevention


## Dataset

* Financial transaction dataset (PaySim simulation)
* Total records: **6,362,620**
* Features include:

  * Transaction type
  * Amount
  * Account balances
  * Fraud indicators (`isFraud`)

## Dataset Access

The dataset used in this project is large (~470MB) and cannot be uploaded to GitHub.

You can download it from:
https://www.kaggle.com/datasets/ealaxi/paysim1

After downloading, place the file inside the `data/` folder.


## Analysis Summary

### Transaction Distribution

* CASH_OUT and PAYMENT transactions are the most frequent
* DEBIT transactions are minimal in comparison
* Indicates that withdrawals and payments dominate system usage


### Monetary Flow

* TRANSFER and CASH_OUT account for the majority of total transaction value
* These transaction types handle large-scale financial movements
* Represent critical channels for monitoring


### Transaction Trend

* Transaction activity varies significantly over time
* Presence of peaks suggests periods of increased financial activity


## Fraud Analysis (Core Focus)

### Fraud Frequency

* Fraud rate: **0.13%**
* Fraud is extremely rare compared to total transactions
* Indicates a highly imbalanced dataset


### Fraud Impact

* Fraudulent transactions involve over **12 billion in value**
* Despite low frequency, financial impact is significant


### Fraud Distribution

* Fraud occurs exclusively in:

  * **CASH_OUT**
  * **TRANSFER**
* Both contribute almost equally to fraud cases


### High-Value Transactions

* Top 10 transactions are all **TRANSFER operations**
* Individual transactions exceed **90 million in value**
* Indicates that large financial movements are concentrated in transfers


## Key Insights

* Fraud is rare but highly impactful
* High-risk activities are concentrated in specific transaction types
* TRANSFER transactions represent the highest financial risk
* Monitoring should prioritize:

  * CASH_OUT
  * TRANSFER


## Tools Used

* SQL (SQLite)
* DB Browser for SQLite


## What I Learned

* Writing structured SQL queries for large datasets
* Using aggregation functions (SUM, COUNT, GROUP BY)
* Performing transaction-level and fraud analysis
* Translating data into business insights

