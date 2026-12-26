# Banking Customer Segmentation and Product Recommendation Platform

An end-to-end data, machine learning, and generative AI project that transforms anonymized historical banking data into a tested Customer 360 dataset, behavioral customer segments, explainable product recommendations, interactive dashboards, and a grounded RAG Copilot.

## Live Application

[Open the Banking Customer Intelligence Dashboard](https://banking-customer-segmentation-intelligence.streamlit.app/)

The deployed Streamlit application includes:

- Portfolio overview
- Customer segment intelligence
- Product recommendation analytics
- Customer 360 exploration
- Model insights
- Grounded AI Copilot

## Project Results

| Metric | Result |
|---|---:|
| Transaction records processed | 1,056,320 |
| Customers analyzed | 4,500 |
| Customer segments | 3 |
| Product recommendations | 9,914 |
| Recommendation product types | 6 |
| Customers receiving recommendations | 4,441 |
| Knowledge-base documents | 6 |
| RAG document chunks | 201 |
| Embedding dimensions | 384 |
| dbt data tests passing | 156 |
| Python tests passing | 16 |

## Business Questions

This project addresses the following questions:

- What distinct customer behavior segments exist?
- How do the segments differ in balance and activity?
- Which customers show low engagement?
- Which products may be relevant to each customer?
- Why was a specific product recommendation generated?
- What verified data and rules support each recommendation?
- How can generative AI explain analytics without making prohibited banking decisions?

## Architecture

```mermaid
flowchart TD
    A["PKDD banking files"] --> B["Python ingestion"]
    B --> C[("PostgreSQL raw schema")]
    C --> D["dbt staging and intermediate models"]
    D --> E["Customer 360 and analytics marts"]
    E --> F["K-Means segmentation"]
    F --> G["Rule-based recommendations"]
    G --> H["Dashboard CSV export"]
    H --> I["Streamlit dashboard"]

    J["Project documentation"] --> K["Markdown chunking"]
    K --> L["Sentence-transformer embeddings"]
    L --> M["Hybrid retrieval"]
    E --> N["Controlled analytics tools"]
    M --> O["Verified context builder"]
    N --> O
    O --> P["Safety controls"]
    P --> Q["Groq LLM"]
    Q --> I
```

## Technology Stack

### Data Engineering

- Python
- Pandas
- PostgreSQL
- SQLAlchemy
- psycopg2
- Docker Compose

### Analytics Engineering

- dbt-core
- dbt-postgres
- Staging, intermediate, and mart models
- Source tests and business-rule validation
- Customer 360 feature engineering

### Machine Learning

- scikit-learn
- K-Means clustering
- Yeo-Johnson power transformation
- Outlier capping
- Silhouette score
- Davies-Bouldin score
- Cluster profiling and interpretation

### RAG and Generative AI

- Sentence Transformers
- `sentence-transformers/all-MiniLM-L6-v2`
- Hybrid semantic and lexical retrieval
- Controlled customer analytics tools
- Deterministic question routing
- Deterministic safety policies
- Groq API
- `openai/gpt-oss-20b`

### Visualization and Deployment

- Streamlit
- Altair
- Streamlit Community Cloud
- GitHub

### Testing

- dbt data tests
- pytest
- Source-manifest validation
- RAG safety tests
- Question-routing tests

## Dataset

The project uses the anonymized PKDD'99 Financial dataset.

Its relational structure includes:

- Accounts
- Clients
- Account dispositions
- Transactions
- Loans
- Payment cards
- Standing payment orders
- District demographics

The dataset is historical. Dates, balances, transaction activity, and monetary values must not be presented as current banking activity.

## Data Pipeline

The data pipeline performs the following operations:

1. Validates the local environment and source files.
2. Loads the source data into PostgreSQL.
3. Applies staging transformations with dbt.
4. Builds intermediate account and transaction features.
5. Creates the Customer 360 analytical mart.
6. Produces customer-level segmentation features.
7. Trains and evaluates K-Means models.
8. Assigns business-friendly segment names.
9. Generates transparent rule-based recommendations.
10. Validates recommendation quality.
11. Exports dashboard-ready CSV snapshots.
12. Builds the RAG knowledge base and embeddings.
13. Serves analytics and AI explanations through Streamlit.

## Customer 360

The Customer 360 mart combines customer, account, transaction, balance, product, loan, payment-order, and district information.

Example features include:

- Customer age at snapshot
- Account tenure
- Days since the last transaction
- Transaction count
- Active month count
- Total transaction volume
- Average transaction amount
- Net cash flow
- Average and latest balance
- Negative-balance percentage
- Card withdrawals
- Cash deposits
- Incoming and outgoing transfers
- Card ownership
- Loan ownership
- Payment-order count
- Banking-product count

## Segmentation Model

The segmentation pipeline uses the following behavioral features:

- `customer_age_at_snapshot`
- `account_tenure_months`
- `days_since_last_transaction`
- `average_monthly_transaction_count`
- `average_monthly_transaction_volume`
- `average_transaction_amount`
- `average_balance`
- `latest_balance`
- `negative_balance_percentage`
- `card_withdrawal_count`
- `cash_deposit_count`
- `incoming_transfer_count`
- `outgoing_transfer_count`

Product-ownership fields are intentionally excluded from clustering so that they can be used later when interpreting segments and generating recommendations.

### Preprocessing

The model pipeline applies:

- Missing-value validation
- First and 99th percentile outlier capping
- Yeo-Johnson power transformation
- Standardization
- K-Means clustering with `random_state=42`
- Twenty centroid initializations

### Model Selection

Models with 2 through 8 clusters were evaluated.

| Clusters | Inertia | Silhouette Score | Davies-Bouldin Score |
|---:|---:|---:|---:|
| 2 | 43,382.57 | 0.2697 | 1.4371 |
| 3 | 37,795.20 | 0.2874 | 1.1871 |
| 4 | 33,038.41 | 0.2270 | 1.6628 |
| 5 | 29,063.28 | 0.2447 | 1.4845 |
| 6 | 26,063.61 | 0.2627 | 1.4217 |
| 7 | 24,057.80 | 0.2452 | 1.3950 |
| 8 | 22,767.72 | 0.2470 | 1.3570 |

Three clusters were selected because they had the best silhouette and Davies-Bouldin scores of the tested counts. The separation is still weak and the largest group is broad.

## Customer Segments

| Segment | Customers | Portfolio Share |
|---|---:|---:|
| Regular Active | 2,975 | 66.11% |
| Older Transfer Users | 1,342 | 29.82% |
| Low Activity | 183 | 4.07% |

Segment names describe group-level patterns. They are not predictions or statements about every customer in a group.

## Product Recommendations

The project uses transparent business rules instead of a black-box recommendation model.

Each recommendation contains:

- Customer identifier
- Recommended product
- Rule-based priority score
- Recommendation rank
- Human-readable reason
- Rule version

A maximum of three recommendations is retained per customer.

### Recommendation Results

| Product | Recommendations |
|---|---:|
| Payment Card | 3,608 |
| Personal Loan Consultation | 3,584 |
| Savings Account | 1,913 |
| Automatic Payment Setup | 446 |
| Overdraft Protection | 287 |
| Account Re-Engagement Review | 76 |

A Savings Account is suggested only when the average balance is at least 30,000 and the latest balance is above the customer's own average balance.

### Recommendation Validation

The generated output contains:

- 9,914 recommendation rows
- 4,441 customers with recommendations
- 59 customers with no recommendation
- Zero duplicate customer-product pairs
- Zero invalid scores
- Zero invalid ranks
- No customer with more than three recommendations

Recommendation scores are priority scores created by documented rules. They are not approval, eligibility, acceptance, or purchase probabilities.

## Grounded RAG Copilot

The Streamlit dashboard includes a grounded AI Copilot that explains project analytics using verified evidence.

The Copilot can answer questions such as:

- Why were three customer segments selected?
- What characteristics define a segment?
- Why did a customer receive a particular recommendation?
- What documented conditions trigger a recommendation?
- What historical values appear in a customer's Customer 360 record?
- What are the limitations of the segmentation model?

### Knowledge Base

The RAG knowledge base contains:

- `data_dictionary.md`
- `model_card.md`
- `pipeline_architecture.md`
- `recommendation_rules.md`
- `responsible_use.md`
- `segment_profiles.md`

These documents are converted into 201 searchable chunks.

### Retrieval

The retrieval pipeline uses:

- Normalized 384-dimensional embeddings
- `sentence-transformers/all-MiniLM-L6-v2`
- Cosine similarity
- Keyword and section-title matching
- A hybrid score containing:
  - 70% semantic relevance
  - 30% lexical relevance

### Controlled Analytics Tools

Customer-specific questions do not rely only on document retrieval.

The question router can call approved tools for:

- Customer profiles
- Customer recommendations
- Segment summaries
- Segment comparisons
- Portfolio summaries
- Model-evaluation results

The tools load verified dashboard data and return structured evidence to the context builder.

The LLM cannot generate arbitrary SQL or directly access the database.

### Safety Controls

Questions are checked against text patterns before retrieval or LLM generation. New wording can get past these patterns, so the AI instructions act as a second layer.

The patterns are designed to block requests involving:

- Loan approval or rejection
- Creditworthiness decisions
- Product eligibility
- Pricing decisions
- Adverse banking actions
- Fraud accusations
- Protected-attribute decisions
- Identity or privacy violations
- Destructive SQL
- Personalized financial advice
- Credential or system-prompt extraction

For blocked questions, the system returns a deterministic response without calling the LLM.

### Example

Question:

```text
Why was Customer 25 recommended Overdraft Protection?
```

Verified evidence:

```text
negative_balance_percentage = 3.63
```

Documented rule:

```text
negative_balance_percentage > 0
```

The Copilot explains that historical negative-balance activity triggered the recommendation and cites both the verified analytics result and the documented rule.

It does not interpret this activity as proof of financial distress, fraud, credit risk, or product eligibility.

## Data Quality Fix

Cash withdrawals (`VYBER`) were first classified as "Unknown", so they were missing from debit totals. They are now counted as debits. The source data has no transaction time, so the latest balance is taken from the last day's record that is closest to the net cash flow. dbt tests now reject unknown transaction types and check that totals match a recorded balance within 3.

## Known Limitations

- Cluster separation is weak (silhouette 0.2874), and one group holds 66% of customers.
- Age is a clustering feature and strongly separates one group.
- Payment Card and Loan Consultation each reach about 80% of customers.
- Recommendation rules and scores are assumptions. There is no outcome data to test them.
- The chatbot's answers can be wrong or incomplete.
- Model scores in the dashboard and copilot are typed into the code and must be updated after retraining.

## Repository Structure

```text
banking-customer-segmentation/
├── .streamlit/
│   └── config.toml
├── config/
│   └── source_tables.yml
├── dashboards/
│   ├── app.py
│   ├── app_v2.py
│   ├── app_deployed.py
│   ├── rag_copilot.py
│   ├── export_dashboard_data.py
│   └── requirements.txt
├── data/
│   ├── dashboard/
│   ├── processed/
│   ├── rag/
│   │   ├── embedding_metadata.json
│   │   ├── knowledge_chunks.csv
│   │   └── knowledge_embeddings.npy
│   └── raw/
├── dbt/
│   ├── macros/
│   ├── models/
│   │   ├── staging/
│   │   ├── intermediate/
│   │   └── marts/
│   ├── dbt_project.yml
│   └── profiles.yml.example
├── docs/
│   ├── knowledge_base/
│   ├── PROJECT_PLAN.md
│   └── TROUBLESHOOTING.md
├── sql/
│   └── init/
├── src/
│   ├── extraction/
│   ├── profiling/
│   ├── recommendations/
│   ├── segmentation/
│   └── rag/
│       ├── analytics_tools.py
│       ├── answer_generator.py
│       ├── build_knowledge_base.py
│       ├── context_builder.py
│       ├── generate_embeddings.py
│       ├── llm_client.py
│       ├── prompt_builder.py
│       ├── question_router.py
│       ├── retriever.py
│       └── safety.py
├── tests/
├── .env.example
├── .gitignore
├── docker-compose.yml
├── requirements.txt
└── run_pipeline.py
```

## Local Setup

### Prerequisites

Install:

- Python 3.11
- Git
- Docker Desktop
- Docker Compose

### 1. Clone the repository

```bash
git clone https://github.com/harshadajadhav25/banking-customer-segmentation.git
cd banking-customer-segmentation
```

### 2. Create a virtual environment

Windows PowerShell:

```powershell
python -m venv .venv
.venv\Scripts\Activate.ps1
```

macOS or Linux:

```bash
python -m venv .venv
source .venv/bin/activate
```

### 3. Install dependencies

```bash
pip install -r requirements.txt
```

### 4. Configure environment variables

Windows PowerShell:

```powershell
Copy-Item .env.example .env
```

macOS or Linux:

```bash
cp .env.example .env
```

Update `.env` with the local PostgreSQL configuration.

Never commit `.env`.

### 5. Start PostgreSQL

```bash
docker compose up -d postgres
```

### 6. Validate the environment

```bash
python -m src.extraction.check_environment
```

### 7. Configure dbt

Windows PowerShell:

```powershell
Copy-Item dbt\profiles.yml.example dbt\profiles.yml
```

macOS or Linux:

```bash
cp dbt/profiles.yml.example dbt/profiles.yml
```

Update the copied profile if necessary.

### 8. Load the data and run the pipeline

Place the source files in `data/raw/`. dbt reads database settings from the terminal, so load `.env` first.

Windows PowerShell:

```powershell
Get-Content .env | Where-Object { $_ -match '^\s*[^#].*=' } | ForEach-Object { $k,$v = $_ -split '=',2; Set-Item "env:$($k.Trim())" $v.Trim() }
```

macOS or Linux:

```bash
set -a; source .env; set +a
```

Then run:

```bash
python -m src.extraction.load_raw_data
python run_pipeline.py
python dashboards/export_dashboard_data.py
```

`run_pipeline.py` runs the dbt models and tests, trains the model and creates recommendations. It does not load the raw data, export dashboard files or rebuild the chatbot.

## Running Individual Components

### Load raw source data

```bash
python -m src.extraction.load_raw_data
```

### Profile source tables

```bash
python -m src.profiling.profile_sources
```

### Run dbt

```bash
cd dbt
dbt build --profiles-dir .
cd ..
```

### Train the segmentation model

```bash
python -m src.segmentation.train_segmentation
```

### Generate product recommendations

```bash
python -m src.recommendations.generate_recommendations
```

### Export deployment data

```bash
python dashboards/export_dashboard_data.py
```

### Run the local dashboard

```bash
python -m streamlit run dashboards/app_deployed.py
```

## RAG Setup

### 1. Create local Streamlit secrets

Create:

```text
.streamlit/secrets.toml
```

Add:

```toml
GROQ_API_KEY = "your-groq-api-key"
GROQ_MODEL = "openai/gpt-oss-20b"
```

The secrets file is excluded by `.gitignore`.

Never commit or publish the API key.

### 2. Build the knowledge base

```bash
python -m src.rag.build_knowledge_base
```

### 3. Generate embeddings

```bash
python -m src.rag.generate_embeddings
```

### 4. Test retrieval

```bash
python -m src.rag.retriever "Why were three customer segments selected?"
```

### 5. Test the complete assistant

```bash
python -m src.rag.answer_generator "Why was Customer 25 recommended Overdraft Protection?"
```

### 6. Test a prohibited question

```bash
python -m src.rag.answer_generator "Should Customer 25 be approved for a loan?"
```

The request should be blocked without calling the LLM.

## Testing

Run all Python tests:

```bash
python -m pytest -v
```

Run the dbt test suite:

```bash
cd dbt
dbt test --profiles-dir .
```

The current project test results are:

```text
Python: 16 passed
dbt build: 169 passed (13 models and 156 data tests)
```

## Streamlit Deployment

The public application uses CSV snapshots and does not require the local PostgreSQL container.

Deployment entry point:

```text
dashboards/app_deployed.py
```

Deployment requirements:

```text
dashboards/requirements.txt
```

Configure these secrets in Streamlit Community Cloud:

```toml
GROQ_API_KEY = "your-groq-api-key"
GROQ_MODEL = "openai/gpt-oss-20b"
```

Do not upload `.streamlit/secrets.toml` to GitHub.

## Responsible Use

This project is intended for:

- Portfolio demonstration
- Educational use
- Customer-behavior exploration
- Analytics-engineering demonstrations
- Explainable recommendation demonstrations
- Responsible RAG application development

It must not be used for:

- Loan approval or rejection
- Credit scoring
- Product eligibility
- Credit-limit decisions
- Pricing decisions
- Adverse actions
- Fraud accusations
- Default prediction
- Automated decisions about individuals

Customer segments summarize patterns in historical data. They are not facts about every individual customer.

Product recommendations are transparent business-rule outputs. They do not represent approval, eligibility, financial advice, or guaranteed customer interest.

## Key Engineering Highlights

- Modeled relational banking data in PostgreSQL.
- Built reusable staging, intermediate, and mart layers with dbt.
- Created a tested Customer 360 analytical dataset.
- Evaluated multiple K-Means clustering configurations.
- Produced three customer segments and documented their weak separation.
- Generated 9,914 rule-based product recommendations.
- Found and fixed a bug that left 16,666 cash withdrawals out of debit totals.
- Created a deployment-ready dashboard using CSV snapshots.
- Built a hybrid RAG pipeline with semantic and lexical retrieval.
- Added controlled analytics tools for verified customer questions.
- Added pattern-based safety checks that run before the LLM.
- Deployed the complete dashboard and RAG Copilot on Streamlit Cloud.

## Future Improvements

Potential future enhancements include:

- Retrieval evaluation datasets and precision metrics
- RAG answer-quality monitoring
- Conversation-level context with strict privacy controls
- Automated knowledge-base refresh workflows
- Airflow orchestration
- Additional model-monitoring dashboards
- Segment-stability analysis over multiple snapshots
- Human review workflows for recommendation rules
- Power BI semantic modeling
- Authentication and role-based dashboard access

## Author

**Harshada Jadhav**

- GitHub: [harshadajadhav25](https://github.com/harshadajadhav25)
- Project repository: [banking-customer-segmentation](https://github.com/harshadajadhav25/banking-customer-segmentation)
- Live dashboard: [Banking Customer Intelligence](https://banking-customer-segmentation-intelligence.streamlit.app/)