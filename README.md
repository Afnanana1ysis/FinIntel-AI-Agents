# FinIntel AI Agents

## Project Overview

FinIntel is a portfolio project that combines financial intelligence, data analytics, and AI-powered workflow automation. It consists of four specialized Telegram agents designed to support human review using synthetic demonstration datasets.

## Agents

| Agent | Function |
|---|---|
| AML Monitoring | Identifies labeled synthetic cases with missing transaction alerts for review. |
| Fraud Analytics | Flags transactions using matching account identifiers and unusually high transaction amounts. |
| KYC & Compliance | Detects simulated missing identification and overdue customer reviews. |
| Financial & Risk | Analyzes revenue, expenses, profitability, and low-margin periods. |

## Workflow Architecture

Telegram CSV upload → n8n trigger → file extraction → rule-based filtering → data aggregation → Gemini AI analysis → Telegram report.

## Demo Results

- AML: 2 accounts selected for review, with 6 transactions totaling 835.64.

- Fraud: 11 of 45 synthetic transactions flagged for review.

- KYC: 10 of 30 accounts flagged, including 6 missing IDs and 5 overdue reviews (one overlap).

- Financial Risk: revenue of 390,000, expenses of 350,000, profit of 40,000, and risk indicators in Q3 and Q4.

## Technologies

- MySQL and SQL

- n8n workflow automation

- Google Gemini

- Telegram Bot API

- CSV data processing

## Reliability and Limitations

The KYC and financial risk reports calculate key figures directly from the structured data, while AI provides qualitative insights. All datasets are synthetic or simulated. The agents are demonstration tools for human review, not automated fraud, compliance, or investment decisions. The risk thresholds are illustrative, not regulatory standards. Production deployment would require stronger input validation, security controls, and independent testing. Private credentials and live bot configurations are excluded.

## Related Project

[AML Transaction Monitoring & Risk Analysis](https://github.com/Afnanana1ysis/AML-Transaction-Monitoring-Risk-Analysis)

## Author

Afnan Mohammed

Banking & Financial Markets | Financial Crime & Fraud Analytics | AML | Compliance | Risk Analysis
