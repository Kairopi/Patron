# Google Cloud Run Deployment Guide for Patron
## Complete Production Deployment Documentation

---

## Table of Contents

1. [Cloud Run Fundamentals](#1-cloud-run-fundamentals)
2. [Patron Architecture on Cloud Run](#2-patron-architecture-on-cloud-run)
3. [GCP Services Integration](#3-gcp-services-integration)
4. [Step-by-Step Deployment](#4-step-by-step-deployment)
5. [Configuration & Environment](#5-configuration--environment)
6. [Monitoring & Logging](#6-monitoring--logging)
7. [Scaling & Performance](#7-scaling--performance)
8. [Security & IAM](#8-security--iam)
9. [CI/CD Pipeline](#9-cicd-pipeline)
10. [Cost Optimization](#10-cost-optimization)
11. [Troubleshooting](#11-troubleshooting)

---

## 1. Cloud Run Fundamentals

### What is Cloud Run?

**Cloud Run** is Google Cloud's fully managed serverless platform for deploying containerized applications. It automatically scales from zero to handle traffic, charges only for resources used, and requires zero infrastructure management.

### Three Resource Types

#### 1.1 Service (HTTP-based)

**Purpose**: Responds to HTTP requests with stateless, ephemeral instances

**Characteristics**:
- Unique, stable HTTPS endpoint
- Autoscales based on requests
- Supports WebSocket connections
- Request timeout: 60 seconds (default), up to 60 minutes
- Ideal for APIs, web apps, webhooks

**Patron Use Cases**:
- `patron-api`: REST API for UI, WebSocket for real-time updates, OAuth callbacks
- `patron-ui`: Next.js frontend serving Mission Control dashboard

**Example**:
```yaml
apiVersion: serving.knative.dev/v1
kind: Service
metadata:
  name: patron-api
spec:
  template:
    spec:
      containers:
      - image: gcr.io/patron-477615/patron-api:latest
        ports:
        - containerPort: 8080
        env:
        - name: GOOGLE_CLOUD_PROJECT
          value: patron-477615
```

#### 1.2 Job (Task-based)

**Purpose**: Handles parallelizable tasks that run to completion

**Characteristics**:
- Executes on-demand or on schedule
- No HTTP endpoint
- Can run multiple tasks in parallel
- Timeout: up to 24 hours
- Ideal for batch processing, data migrations, scheduled tasks

**Patron Use Cases**:
- Daily analytics aggregation
- Batch email processing
- Contract PDF batch analysis
- Database cleanup jobs

**Example**:
```yaml
apiVersion: run.googleapis.com/v1
kind: Job
metadata:
  name: patron-analytics-job
spec:
  template:
    spec:
      template:
        spec:
          containers:
          - image: gcr.io/patron-477615/patron-analytics:latest
            env:
            - name: JOB_TYPE
              value: daily_aggregation
```

#### 1.3 Worker Pool (Pull-based)

**Purpose**: Handles non-request-based workloads like message queue consumers

**Characteristics**:
- Pulls work from queues (Pub/Sub, Kafka, RabbitMQ)
- Long-running processes
- No HTTP endpoint
- Timeout: up to 24 hours
- Ideal for event processing, background tasks

**Patron Use Cases**:
- `patron-worker`: Consumes Pub/Sub messages for negotiations, contract analysis
- Long-running agent workflows
- Email monitoring and processing

**Example**:
```yaml
apiVersion: run.googleapis.com/v1
kind: Service
metadata:
  name: patron-worker
  annotations:
    run.googleapis.com/launch-stage: BETA
spec:
  template:
    spec:
      containers:
      - image: gcr.io/patron-477615/patron-worker:latest
        env:
        - name: PUBSUB_SUBSCRIPTION
          value: projects/patron-477615/subscriptions/negotiate-task-sub
```

### Key Benefits for Patron

✅ **Zero Infrastructure Management**: No servers to provision or maintain  
✅ **Automatic Scaling**: Handles traffic spikes during viral campaigns  
✅ **Pay-per-Use**: Only charged when agents are processing  
✅ **Fast Deployments**: New versions deployed in seconds  
✅ **Built-in Security**: HTTPS, IAM, VPC integration  
✅ **Global Availability**: Deploy to multiple regions  

---

## 2. Patron Architecture on Cloud Run

### 2.1 Service Architecture Diagram

```
┌─────────────────────────────────────────────────────────────┐
│                        Internet                             │
└────────────────────┬────────────────────────────────────────┘
                     │
                     ▼
         ┌───────────────────────┐
         │   Cloud Load Balancer │
         └───────────┬───────────┘
                     │
        ┌────────────┴────────────┐
        │                         │
        ▼                         ▼
┌───────────────┐         ┌──────────────┐
│  patron-ui    │         │  patron-api  │
│  (Service)    │◄────────┤  (Service)   │
│  Next.js      │         │  FastAPI     │
│  Port: 3000   │         │  Port: 8080  │
└───────────────┘         └──────┬───────┘
                                 │
                                 │ Pub/Sub
                                 ▼
                         ┌───────────────┐
                         │ patron-worker │
                         │ (Worker Pool) │
                         │ ADK Agents    │
                         └───────┬───────┘
                                 │
        ┌────────────────────────┼────────────────────────┐
        │                        │                        │
        ▼                        ▼                        ▼
┌──────────────┐        ┌──────────────┐       ┌──────────────┐
│  Firestore   │        │   Pub/Sub    │       │Cloud Storage │
│  Database    │        │   Topics     │       │  PDFs/Files  │
└──────────────┘        └──────────────┘       └──────────────┘
        │                        │                        │
        └────────────────────────┼────────────────────────┘
                                 │
                                 ▼
                         ┌──────────────┐
                         │  BigQuery    │
                         │  Analytics   │
                         └──────────────┘
```

### 2.2 Service Breakdown

#### patron-api (Cloud Run Service)

**Responsibilities**:
- REST API endpoints for UI
- WebSocket server for real-time updates
- OAuth 2.0 flow handling
- Synchronous agent invocations (CoordinatorAgent, TriageAgent)
- Pub/Sub message publishing

**Configuration**:
```yaml
Service Name: patron-api
Region: us-central1
Port: 8080
Min Instances: 0
Max Instances: 10
CPU: 1
Memory: 512Mi
Timeout: 60s
Concurrency: 80
```

**Endpoints**:
- `POST /api/deals` - Create new deal
- `GET /api/deals/:id` - Get deal details
- `POST /api/deals/:id/engage` - Start negotiation
- `WS /ws` - WebSocket for real-time updates
- `GET /oauth/callback` - Gmail OAuth callback
- `GET /health` - Health check

#### patron-worker (Cloud Run Worker Pool)

**Responsibilities**:
- Consume Pub/Sub messages
- Execute long-running agent workflows
- NegotiationAgent, ContractCriticAgent, ResearchAgent, ProspectingAgent
- Update Firestore with results

**Configuration**:
```yaml
Service Name: patron-worker
Region: us-central1
Min Instances: 0
Max Instances: 5
CPU: 2
Memory: 1Gi
Timeout: 300s (5 minutes)
```

**Subscriptions**:
- `negotiate-task-sub` → NegotiationAgent
- `analyze-contract-sub` → ContractCriticAgent
- `research-company-sub` → ResearchAgent
- `prospect-company-sub` → ProspectingAgent

#### patron-ui (Cloud Run Service)

**Responsibilities**:
- Serve Next.js frontend
- Mission Control dashboard
- Static assets
- Server-side rendering

**Configuration**:
```yaml
Service Name: patron-ui
Region: us-central1
Port: 3000
Min Instances: 0
Max Instances: 5
CPU: 1
Memory: 512Mi
Timeout: 60s
```


---

## 3. GCP Services Integration

### 3.1 Firestore (NoSQL Database)

**Purpose**: Primary database for all application data

**Collections Structure**:
```
firestore/
├── users/
│   └── {userId}/
│       ├── profile/
│       │   └── default (creator info, portfolio)
│       ├── policies/
│       │   └── default (negotiation rules)
│       ├── deals/
│       │   └── {dealId} (deal state, history)
│       ├── wishlist/
│       │   └── {companyId} (dream companies)
│       └── audit_logs/
│           └── {logId} (agent actions)
```

**Setup Commands**:
```bash
# Create Firestore database
gcloud firestore databases create --location=us-central1

# Create indexes
gcloud firestore indexes composite create \
  --collection-group=deals \
  --field-config field-path=status,order=ASCENDING \
  --field-config field-path=updated_at,order=DESCENDING

gcloud firestore indexes composite create \
  --collection-group=deals \
  --field-config field-path=user_id,order=ASCENDING \
  --field-config field-path=state,order=ASCENDING
```

**Security Rules**:
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // User data isolation
    match /users/{userId} {
      allow read, write: if request.auth.uid == userId;
      
      match /{document=**} {
        allow read, write: if request.auth.uid == userId;
      }
    }
    
    // Service account access for agents
    match /{document=**} {
      allow read, write: if request.auth.token.email.matches('.*@patron-477615.iam.gserviceaccount.com');
    }
  }
}
```

**Python Integration**:
```python
from google.cloud import firestore

db = firestore.Client(project='patron-477615')

# Create deal
deal_ref = db.collection('users').document(user_id).collection('deals').document()
deal_ref.set({
    'brand_name': 'Nike',
    'offer_amount': 5000,
    'status': 'pending_review',
    'created_at': firestore.SERVER_TIMESTAMP
})

# Query deals
deals = db.collection('users').document(user_id).collection('deals') \
    .where('status', '==', 'negotiating') \
    .order_by('updated_at', direction=firestore.Query.DESCENDING) \
    .limit(10) \
    .stream()
```

### 3.2 Pub/Sub (Event-Driven Messaging)

**Purpose**: Decouple API from long-running agent workflows

**Topics & Subscriptions**:
```
Topics:
├── negotiate-task (negotiation workflows)
├── analyze-contract (contract analysis)
├── research-company (company research)
├── prospect-company (outbound outreach)
└── email-received (Gmail webhooks)

Subscriptions:
├── negotiate-task-sub → patron-worker
├── analyze-contract-sub → patron-worker
├── research-company-sub → patron-worker
└── prospect-company-sub → patron-worker
```

**Setup Commands**:
```bash
# Create topics
gcloud pubsub topics create negotiate-task
gcloud pubsub topics create analyze-contract
gcloud pubsub topics create research-company
gcloud pubsub topics create prospect-company
gcloud pubsub topics create email-received

# Create push subscriptions
gcloud pubsub subscriptions create negotiate-task-sub \
  --topic=negotiate-task \
  --push-endpoint=https://patron-worker-HASH-uc.a.run.app/pubsub/negotiate \
  --ack-deadline=300 \
  --message-retention-duration=7d

gcloud pubsub subscriptions create analyze-contract-sub \
  --topic=analyze-contract \
  --push-endpoint=https://patron-worker-HASH-uc.a.run.app/pubsub/analyze \
  --ack-deadline=300

# Create dead letter topic for failed messages
gcloud pubsub topics create patron-dead-letter

# Update subscription with dead letter policy
gcloud pubsub subscriptions update negotiate-task-sub \
  --dead-letter-topic=patron-dead-letter \
  --max-delivery-attempts=5
```

**Publishing Messages (API)**:
```python
from google.cloud import pubsub_v1
import json

publisher = pubsub_v1.PublisherClient()
topic_path = publisher.topic_path('patron-477615', 'negotiate-task')

message_data = {
    'deal_id': 'deal_123',
    'user_id': 'user_456',
    'action': 'negotiate',
    'round': 1
}

future = publisher.publish(
    topic_path,
    json.dumps(message_data).encode('utf-8'),
    deal_id='deal_123',
    user_id='user_456'
)

message_id = future.result()
print(f'Published message: {message_id}')
```

**Consuming Messages (Worker)**:
```python
from fastapi import FastAPI, Request
import base64
import json

app = FastAPI()

@app.post("/pubsub/negotiate")
async def handle_negotiate(request: Request):
    envelope = await request.json()
    
    # Decode Pub/Sub message
    message_data = base64.b64decode(envelope['message']['data']).decode('utf-8')
    data = json.loads(message_data)
    
    try:
        # Execute negotiation agent
        result = negotiation_agent.execute_negotiation(
            data['deal_id'],
            data['user_id']
        )
        
        # Return 200 to acknowledge message
        return {"status": "success", "result": result}
    except Exception as e:
        # Return 500 to retry message
        return {"status": "error", "error": str(e)}, 500
```

### 3.3 Cloud Storage (Blob Store)

**Purpose**: Store contract PDFs, email attachments, user uploads

**Buckets**:
```
Buckets:
├── patron-contracts (contract PDFs)
├── patron-attachments (email attachments)
├── patron-uploads (user portfolio files)
└── patron-exports (analytics exports)
```

**Setup Commands**:
```bash
# Create buckets
gsutil mb -p patron-477615 -c STANDARD -l us-central1 gs://patron-contracts
gsutil mb -p patron-477615 -c STANDARD -l us-central1 gs://patron-attachments
gsutil mb -p patron-477615 -c STANDARD -l us-central1 gs://patron-uploads

# Set lifecycle policies (delete after 90 days)
cat > lifecycle.json << EOF
{
  "lifecycle": {
    "rule": [
      {
        "action": {"type": "Delete"},
        "condition": {"age": 90}
      }
    ]
  }
}
EOF

gsutil lifecycle set lifecycle.json gs://patron-contracts

# Set CORS for uploads
cat > cors.json << EOF
[
  {
    "origin": ["https://patron-ui-HASH-uc.a.run.app"],
    "method": ["GET", "PUT", "POST"],
    "responseHeader": ["Content-Type"],
    "maxAgeSeconds": 3600
  }
]
EOF

gsutil cors set cors.json gs://patron-uploads
```

**Python Integration**:
```python
from google.cloud import storage

storage_client = storage.Client(project='patron-477615')

# Upload contract PDF
def upload_contract(deal_id, pdf_bytes):
    bucket = storage_client.bucket('patron-contracts')
    blob = bucket.blob(f'{deal_id}/contract.pdf')
    blob.upload_from_string(pdf_bytes, content_type='application/pdf')
    
    # Make publicly readable (optional)
    blob.make_public()
    
    return blob.public_url

# Download for analysis
def download_contract(deal_id):
    bucket = storage_client.bucket('patron-contracts')
    blob = bucket.blob(f'{deal_id}/contract.pdf')
    return blob.download_as_bytes()

# Generate signed URL (temporary access)
def get_signed_url(deal_id):
    bucket = storage_client.bucket('patron-contracts')
    blob = bucket.blob(f'{deal_id}/contract.pdf')
    
    url = blob.generate_signed_url(
        version='v4',
        expiration=datetime.timedelta(hours=1),
        method='GET'
    )
    return url
```

### 3.4 BigQuery (Analytics Data Warehouse)

**Purpose**: Store and analyze deal metrics, agent performance

**Dataset Structure**:
```
patron_analytics/
├── deals (fact table)
├── negotiations (negotiation rounds)
├── agent_executions (agent performance)
├── contracts (contract analysis results)
└── outreach (prospecting metrics)
```

**Setup Commands**:
```bash
# Create dataset
bq mk --dataset --location=us-central1 patron-477615:patron_analytics

# Create deals table
bq mk --table patron-477615:patron_analytics.deals \
  deal_id:STRING,user_id:STRING,brand_name:STRING,offer_amount:FLOAT64,\
  status:STRING,created_at:TIMESTAMP,updated_at:TIMESTAMP,\
  negotiation_rounds:INT64,final_amount:FLOAT64

# Create agent executions table
bq mk --table patron-477615:patron_analytics.agent_executions \
  execution_id:STRING,agent_name:STRING,deal_id:STRING,\
  started_at:TIMESTAMP,completed_at:TIMESTAMP,duration_ms:INT64,\
  status:STRING,error_message:STRING
```

**Streaming Inserts**:
```python
from google.cloud import bigquery

bq_client = bigquery.Client(project='patron-477615')

def log_deal_to_bigquery(deal):
    table_id = 'patron-477615.patron_analytics.deals'
    
    rows_to_insert = [{
        'deal_id': deal['id'],
        'user_id': deal['user_id'],
        'brand_name': deal['brand_name'],
        'offer_amount': deal['offer_amount'],
        'status': deal['status'],
        'created_at': deal['created_at'].isoformat(),
        'updated_at': deal['updated_at'].isoformat(),
        'negotiation_rounds': deal.get('negotiation_round', 0)
    }]
    
    errors = bq_client.insert_rows_json(table_id, rows_to_insert)
    
    if errors:
        print(f'BigQuery insert errors: {errors}')
```

**Analytics Queries**:
```sql
-- Success rate by user
SELECT 
  user_id,
  COUNT(*) as total_deals,
  COUNTIF(status = 'accepted') as accepted_deals,
  ROUND(COUNTIF(status = 'accepted') / COUNT(*) * 100, 2) as success_rate,
  AVG(final_amount) as avg_deal_value
FROM `patron-477615.patron_analytics.deals`
WHERE created_at >= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 30 DAY)
GROUP BY user_id
ORDER BY success_rate DESC;

-- Agent performance
SELECT 
  agent_name,
  COUNT(*) as executions,
  AVG(duration_ms) as avg_duration_ms,
  COUNTIF(status = 'success') / COUNT(*) * 100 as success_rate
FROM `patron-477615.patron_analytics.agent_executions`
WHERE started_at >= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 7 DAY)
GROUP BY agent_name
ORDER BY executions DESC;
```

### 3.5 Secret Manager (Secure Secrets)

**Purpose**: Store API keys, OAuth tokens, credentials

**Setup Commands**:
```bash
# Create secrets
echo -n "YOUR_GMAIL_CLIENT_SECRET" | gcloud secrets create gmail-client-secret --data-file=-
echo -n "YOUR_SERPAPI_KEY" | gcloud secrets create serpapi-key --data-file=-
echo -n "YOUR_HUNTER_IO_KEY" | gcloud secrets create hunter-io-key --data-file=-

# Note: Google Cloud Text-to-Speech uses native GCP authentication
# No API key needed - it uses the service account automatically!

# Grant access to Cloud Run service account
gcloud secrets add-iam-policy-binding gmail-client-secret \
  --member="serviceAccount:patron-worker@patron-477615.iam.gserviceaccount.com" \
  --role="roles/secretmanager.secretAccessor"
```

**Access in Code**:
```python
from google.cloud import secretmanager

def get_secret(secret_id):
    client = secretmanager.SecretManagerServiceClient()
    name = f"projects/patron-477615/secrets/{secret_id}/versions/latest"
    response = client.access_secret_version(request={"name": name})
    return response.payload.data.decode('UTF-8')

# Usage
gmail_secret = get_secret('gmail-client-secret')
serpapi_key = get_secret('serpapi-key')
```


---

## 4. Step-by-Step Deployment

### 4.1 Prerequisites

```bash
# Install gcloud CLI
# https://cloud.google.com/sdk/docs/install

# Authenticate
gcloud auth login

# Set project
gcloud config set project patron-477615

# Enable required APIs
gcloud services enable run.googleapis.com
gcloud services enable firestore.googleapis.com
gcloud services enable pubsub.googleapis.com
gcloud services enable storage.googleapis.com
gcloud services enable bigquery.googleapis.com
gcloud services enable secretmanager.googleapis.com
gcloud services enable cloudbuild.googleapis.com
gcloud services enable artifactregistry.googleapis.com
gcloud services enable aiplatform.googleapis.com
```

### 4.2 Create Service Accounts

```bash
# Create service account for API
gcloud iam service-accounts create patron-api \
  --display-name="Patron API Service Account"

# Create service account for Worker
gcloud iam service-accounts create patron-worker \
  --display-name="Patron Worker Service Account"

# Grant permissions to API service account
gcloud projects add-iam-policy-binding patron-477615 \
  --member="serviceAccount:patron-api@patron-477615.iam.gserviceaccount.com" \
  --role="roles/datastore.user"

gcloud projects add-iam-policy-binding patron-477615 \
  --member="serviceAccount:patron-api@patron-477615.iam.gserviceaccount.com" \
  --role="roles/pubsub.publisher"

# Grant permissions to Worker service account
gcloud projects add-iam-policy-binding patron-477615 \
  --member="serviceAccount:patron-worker@patron-477615.iam.gserviceaccount.com" \
  --role="roles/datastore.user"

gcloud projects add-iam-policy-binding patron-477615 \
  --member="serviceAccount:patron-worker@patron-477615.iam.gserviceaccount.com" \
  --role="roles/pubsub.subscriber"

gcloud projects add-iam-policy-binding patron-477615 \
  --member="serviceAccount:patron-worker@patron-477615.iam.gserviceaccount.com" \
  --role="roles/storage.objectAdmin"

gcloud projects add-iam-policy-binding patron-477615 \
  --member="serviceAccount:patron-worker@patron-477615.iam.gserviceaccount.com" \
  --role="roles/aiplatform.user"
```

### 4.3 Build and Push Docker Images

**patron-api/Dockerfile**:
```dockerfile
FROM python:3.11-slim

WORKDIR /app

# Install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy application code
COPY . .

# Expose port
EXPOSE 8080

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD python -c "import requests; requests.get('http://localhost:8080/health')"

# Run application
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8080"]
```

**Build Commands**:
```bash
# Build and push API image
cd patron-api
gcloud builds submit --tag gcr.io/patron-477615/patron-api:latest

# Build and push Worker image
cd ../patron-worker
gcloud builds submit --tag gcr.io/patron-477615/patron-worker:latest

# Build and push UI image
cd ../patron-ui
gcloud builds submit --tag gcr.io/patron-477615/patron-ui:latest
```

### 4.4 Deploy Services Using Cloud Run MCP

**Deploy patron-api**:
```bash
gcloud run deploy patron-api \
  --image gcr.io/patron-477615/patron-api:latest \
  --platform managed \
  --region us-central1 \
  --service-account patron-api@patron-477615.iam.gserviceaccount.com \
  --allow-unauthenticated \
  --port 8080 \
  --memory 512Mi \
  --cpu 1 \
  --timeout 60s \
  --min-instances 0 \
  --max-instances 10 \
  --concurrency 80 \
  --set-env-vars="GOOGLE_CLOUD_PROJECT=patron-477615,ENVIRONMENT=production" \
  --set-secrets="GMAIL_CLIENT_SECRET=gmail-client-secret:latest"
```

**Deploy patron-worker**:
```bash
gcloud run deploy patron-worker \
  --image gcr.io/patron-477615/patron-worker:latest \
  --platform managed \
  --region us-central1 \
  --service-account patron-worker@patron-477615.iam.gserviceaccount.com \
  --no-allow-unauthenticated \
  --port 8080 \
  --memory 1Gi \
  --cpu 2 \
  --timeout 300s \
  --min-instances 0 \
  --max-instances 5 \
  --concurrency 1 \
  --set-env-vars="GOOGLE_CLOUD_PROJECT=patron-477615,ENVIRONMENT=production" \
  --set-secrets="SERPAPI_KEY=serpapi-key:latest"
```

**Deploy patron-ui**:
```bash
gcloud run deploy patron-ui \
  --image gcr.io/patron-477615/patron-ui:latest \
  --platform managed \
  --region us-central1 \
  --allow-unauthenticated \
  --port 3000 \
  --memory 512Mi \
  --cpu 1 \
  --timeout 60s \
  --min-instances 0 \
  --max-instances 5 \
  --set-env-vars="NEXT_PUBLIC_API_URL=https://patron-api-HASH-uc.a.run.app"
```

### 4.5 Configure Pub/Sub Push Subscriptions

```bash
# Get worker service URL
WORKER_URL=$(gcloud run services describe patron-worker --region=us-central1 --format='value(status.url)')

# Update subscriptions with worker URL
gcloud pubsub subscriptions update negotiate-task-sub \
  --push-endpoint="${WORKER_URL}/pubsub/negotiate"

gcloud pubsub subscriptions update analyze-contract-sub \
  --push-endpoint="${WORKER_URL}/pubsub/analyze"

gcloud pubsub subscriptions update research-company-sub \
  --push-endpoint="${WORKER_URL}/pubsub/research"

gcloud pubsub subscriptions update prospect-company-sub \
  --push-endpoint="${WORKER_URL}/pubsub/prospect"

# Grant Pub/Sub permission to invoke worker
gcloud run services add-iam-policy-binding patron-worker \
  --region=us-central1 \
  --member="serviceAccount:service-456964060269@gcp-sa-pubsub.iam.gserviceaccount.com" \
  --role="roles/run.invoker"
```

### 4.6 Verify Deployment

```bash
# Get service URLs
gcloud run services list --region=us-central1

# Test API health
API_URL=$(gcloud run services describe patron-api --region=us-central1 --format='value(status.url)')
curl ${API_URL}/health

# Test UI
UI_URL=$(gcloud run services describe patron-ui --region=us-central1 --format='value(status.url)')
echo "Visit: ${UI_URL}"

# Check logs
gcloud run services logs read patron-api --region=us-central1 --limit=50
```

---

## 5. Configuration & Environment

### 5.1 Environment Variables

**patron-api**:
```bash
GOOGLE_CLOUD_PROJECT=patron-477615
ENVIRONMENT=production
FIRESTORE_DATABASE=(default)
CORS_ORIGINS=https://patron-ui-HASH-uc.a.run.app
JWT_SECRET=<from-secret-manager>
GMAIL_CLIENT_ID=<from-secret-manager>
GMAIL_CLIENT_SECRET=<from-secret-manager>
```

**patron-worker**:
```bash
GOOGLE_CLOUD_PROJECT=patron-477615
ENVIRONMENT=production
FIRESTORE_DATABASE=(default)
SERPAPI_KEY=<from-secret-manager>
HUNTER_IO_KEY=<from-secret-manager>
# Google Cloud TTS uses native GCP auth - no API key needed!
GEMINI_MODEL=gemini-2.0-flash-exp
```

**patron-ui**:
```bash
NEXT_PUBLIC_API_URL=https://patron-api-HASH-uc.a.run.app
NEXT_PUBLIC_WS_URL=wss://patron-api-HASH-uc.a.run.app/ws
NEXT_PUBLIC_ENVIRONMENT=production
```

### 5.2 Update Environment Variables

```bash
# Update API env vars
gcloud run services update patron-api \
  --region=us-central1 \
  --update-env-vars="NEW_VAR=value"

# Update secrets
gcloud run services update patron-worker \
  --region=us-central1 \
  --update-secrets="NEW_SECRET=secret-name:latest"
```

### 5.3 Cloud Run YAML Configuration

**patron-api.yaml**:
```yaml
apiVersion: serving.knative.dev/v1
kind: Service
metadata:
  name: patron-api
  labels:
    cloud.googleapis.com/location: us-central1
  annotations:
    run.googleapis.com/ingress: all
    run.googleapis.com/launch-stage: GA
spec:
  template:
    metadata:
      annotations:
        autoscaling.knative.dev/minScale: '0'
        autoscaling.knative.dev/maxScale: '10'
        run.googleapis.com/cpu-throttling: 'true'
        run.googleapis.com/startup-cpu-boost: 'true'
    spec:
      serviceAccountName: patron-api@patron-477615.iam.gserviceaccount.com
      containerConcurrency: 80
      timeoutSeconds: 60
      containers:
      - image: gcr.io/patron-477615/patron-api:latest
        ports:
        - name: http1
          containerPort: 8080
        resources:
          limits:
            cpu: '1000m'
            memory: 512Mi
        env:
        - name: GOOGLE_CLOUD_PROJECT
          value: patron-477615
        - name: ENVIRONMENT
          value: production
```

**Deploy from YAML**:
```bash
gcloud run services replace patron-api.yaml --region=us-central1
```

---

## 6. Monitoring & Logging

### 6.1 Cloud Logging

**Structured Logging in Python**:
```python
import logging
import json
from google.cloud import logging as cloud_logging

# Initialize Cloud Logging
logging_client = cloud_logging.Client()
logging_client.setup_logging()

# Create structured logger
logger = logging.getLogger('patron-api')

# Log with structured data
logger.info('Deal created', extra={
    'deal_id': 'deal_123',
    'user_id': 'user_456',
    'brand_name': 'Nike',
    'offer_amount': 5000
})

# Log errors with context
try:
    result = agent.execute()
except Exception as e:
    logger.error('Agent execution failed', extra={
        'agent_name': 'NegotiationAgent',
        'deal_id': 'deal_123',
        'error': str(e),
        'traceback': traceback.format_exc()
    })
```

**Query Logs**:
```bash
# View recent logs
gcloud logging read "resource.type=cloud_run_revision AND resource.labels.service_name=patron-api" \
  --limit=50 \
  --format=json

# Filter by severity
gcloud logging read "resource.type=cloud_run_revision AND severity>=ERROR" \
  --limit=20

# Search for specific deal
gcloud logging read "jsonPayload.deal_id=\"deal_123\"" --limit=10
```

### 6.2 Cloud Monitoring

**Create Dashboard**:
```bash
# Create monitoring dashboard
gcloud monitoring dashboards create --config-from-file=dashboard.json
```

**dashboard.json**:
```json
{
  "displayName": "Patron Monitoring",
  "mosaicLayout": {
    "columns": 12,
    "tiles": [
      {
        "width": 6,
        "height": 4,
        "widget": {
          "title": "API Request Count",
          "xyChart": {
            "dataSets": [{
              "timeSeriesQuery": {
                "timeSeriesFilter": {
                  "filter": "resource.type=\"cloud_run_revision\" resource.labels.service_name=\"patron-api\" metric.type=\"run.googleapis.com/request_count\""
                }
              }
            }]
          }
        }
      },
      {
        "width": 6,
        "height": 4,
        "widget": {
          "title": "API Latency (p95)",
          "xyChart": {
            "dataSets": [{
              "timeSeriesQuery": {
                "timeSeriesFilter": {
                  "filter": "resource.type=\"cloud_run_revision\" resource.labels.service_name=\"patron-api\" metric.type=\"run.googleapis.com/request_latencies\"",
                  "aggregation": {
                    "alignmentPeriod": "60s",
                    "perSeriesAligner": "ALIGN_DELTA",
                    "crossSeriesReducer": "REDUCE_PERCENTILE_95"
                  }
                }
              }
            }]
          }
        }
      }
    ]
  }
}
```

**Key Metrics to Monitor**:
- Request count
- Request latency (p50, p95, p99)
- Error rate
- Instance count
- CPU utilization
- Memory utilization
- Cold start count
- Pub/Sub message age

### 6.3 Alerts

**Create Alert Policy**:
```bash
# High error rate alert
gcloud alpha monitoring policies create \
  --notification-channels=CHANNEL_ID \
  --display-name="Patron API High Error Rate" \
  --condition-display-name="Error rate > 5%" \
  --condition-threshold-value=0.05 \
  --condition-threshold-duration=300s \
  --condition-filter='resource.type="cloud_run_revision" AND resource.labels.service_name="patron-api" AND metric.type="run.googleapis.com/request_count" AND metric.labels.response_code_class="5xx"'
```

**Alert Channels**:
- Email notifications
- Slack webhooks
- PagerDuty integration
- SMS (via Cloud Functions)


---

## 7. Scaling & Performance

### 7.1 Autoscaling Configuration

**Request-based Autoscaling (API)**:
```bash
gcloud run services update patron-api \
  --region=us-central1 \
  --min-instances=1 \
  --max-instances=100 \
  --concurrency=80 \
  --cpu-throttling \
  --cpu-boost
```

**Concurrency Settings**:
- **patron-api**: 80 concurrent requests per instance
- **patron-worker**: 1 concurrent request (long-running tasks)
- **patron-ui**: 80 concurrent requests per instance

**Min/Max Instances**:
```
Development:
- min: 0, max: 5 (cost optimization)

Production:
- API: min: 1, max: 100 (avoid cold starts)
- Worker: min: 0, max: 20 (scale with load)
- UI: min: 1, max: 50 (fast page loads)
```

### 7.2 Performance Optimization

**1. Enable CPU Boost**:
```bash
# Faster cold starts
gcloud run services update patron-api \
  --region=us-central1 \
  --cpu-boost
```

**2. Use HTTP/2**:
```python
# FastAPI automatically uses HTTP/2
# Enables multiplexing and header compression
```

**3. Implement Caching**:
```python
from functools import lru_cache
import redis

# In-memory cache
@lru_cache(maxsize=1000)
def get_user_policies(user_id):
    return fetch_from_firestore(user_id)

# Redis cache for cross-instance sharing
redis_client = redis.Redis(host='REDIS_HOST', port=6379)

def get_cached_data(key):
    cached = redis_client.get(key)
    if cached:
        return json.loads(cached)
    
    data = fetch_expensive_data()
    redis_client.setex(key, 3600, json.dumps(data))
    return data
```

**4. Optimize Container Size**:
```dockerfile
# Use slim base image
FROM python:3.11-slim

# Multi-stage build
FROM python:3.11 as builder
WORKDIR /app
COPY requirements.txt .
RUN pip install --user -r requirements.txt

FROM python:3.11-slim
COPY --from=builder /root/.local /root/.local
COPY . /app
WORKDIR /app
CMD ["python", "main.py"]
```

**5. Connection Pooling**:
```python
from google.cloud import firestore

# Reuse Firestore client
db = firestore.Client()

# Connection pooling for external APIs
import httpx

http_client = httpx.AsyncClient(
    limits=httpx.Limits(max_keepalive_connections=20, max_connections=100)
)
```

### 7.3 Load Testing

**Using Apache Bench**:
```bash
# Test API endpoint
ab -n 1000 -c 10 https://patron-api-HASH-uc.a.run.app/health

# Test with POST data
ab -n 100 -c 5 -p deal.json -T application/json \
  https://patron-api-HASH-uc.a.run.app/api/deals
```

**Using Locust**:
```python
from locust import HttpUser, task, between

class PatronUser(HttpUser):
    wait_time = between(1, 3)
    
    @task
    def get_deals(self):
        self.client.get("/api/deals")
    
    @task(3)
    def create_deal(self):
        self.client.post("/api/deals", json={
            "brand_name": "Nike",
            "offer_amount": 5000
        })
```

**Run Load Test**:
```bash
locust -f loadtest.py --host=https://patron-api-HASH-uc.a.run.app
```

---

## 8. Security & IAM

### 8.1 Service-to-Service Authentication

**Invoke Worker from API**:
```python
import google.auth
from google.auth.transport.requests import Request
import requests

def invoke_worker(endpoint, data):
    # Get ID token for service account
    credentials, project = google.auth.default()
    auth_req = Request()
    credentials.refresh(auth_req)
    id_token = credentials.id_token
    
    # Call worker with authentication
    response = requests.post(
        f"https://patron-worker-HASH-uc.a.run.app{endpoint}",
        json=data,
        headers={"Authorization": f"Bearer {id_token}"}
    )
    return response.json()
```

**Grant Invoker Permission**:
```bash
gcloud run services add-iam-policy-binding patron-worker \
  --region=us-central1 \
  --member="serviceAccount:patron-api@patron-477615.iam.gserviceaccount.com" \
  --role="roles/run.invoker"
```

### 8.2 User Authentication

**JWT-based Auth**:
```python
from fastapi import Depends, HTTPException, status
from fastapi.security import HTTPBearer, HTTPAuthorizationCredentials
import jwt

security = HTTPBearer()

def verify_token(credentials: HTTPAuthorizationCredentials = Depends(security)):
    try:
        payload = jwt.decode(
            credentials.credentials,
            JWT_SECRET,
            algorithms=["HS256"]
        )
        return payload["user_id"]
    except jwt.InvalidTokenError:
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Invalid authentication credentials"
        )

@app.get("/api/deals")
async def get_deals(user_id: str = Depends(verify_token)):
    # User is authenticated
    deals = fetch_user_deals(user_id)
    return deals
```

### 8.3 Network Security

**VPC Connector (Optional)**:
```bash
# Create VPC connector for private resources
gcloud compute networks vpc-access connectors create patron-connector \
  --region=us-central1 \
  --range=10.8.0.0/28

# Attach to Cloud Run service
gcloud run services update patron-api \
  --region=us-central1 \
  --vpc-connector=patron-connector \
  --vpc-egress=private-ranges-only
```

**Ingress Control**:
```bash
# Restrict to internal traffic only
gcloud run services update patron-worker \
  --region=us-central1 \
  --ingress=internal

# Allow only Cloud Load Balancing
gcloud run services update patron-api \
  --region=us-central1 \
  --ingress=internal-and-cloud-load-balancing
```

### 8.4 Data Encryption

**At Rest**:
- Firestore: Encrypted by default with Google-managed keys
- Cloud Storage: Encrypted by default
- BigQuery: Encrypted by default

**In Transit**:
- All Cloud Run services use HTTPS
- Internal service-to-service uses mTLS

**Customer-Managed Encryption Keys (Optional)**:
```bash
# Create KMS key
gcloud kms keyrings create patron-keyring --location=us-central1

gcloud kms keys create patron-key \
  --location=us-central1 \
  --keyring=patron-keyring \
  --purpose=encryption

# Use with Cloud Storage
gsutil kms encryption -k projects/patron-477615/locations/us-central1/keyRings/patron-keyring/cryptoKeys/patron-key \
  gs://patron-contracts
```

---

## 9. CI/CD Pipeline

### 9.1 Cloud Build Configuration

**cloudbuild.yaml**:
```yaml
steps:
  # Run tests
  - name: 'python:3.11'
    entrypoint: 'bash'
    args:
      - '-c'
      - |
        pip install -r requirements.txt
        pytest tests/
  
  # Build Docker image
  - name: 'gcr.io/cloud-builders/docker'
    args:
      - 'build'
      - '-t'
      - 'gcr.io/$PROJECT_ID/patron-api:$COMMIT_SHA'
      - '-t'
      - 'gcr.io/$PROJECT_ID/patron-api:latest'
      - '.'
  
  # Push to Container Registry
  - name: 'gcr.io/cloud-builders/docker'
    args:
      - 'push'
      - 'gcr.io/$PROJECT_ID/patron-api:$COMMIT_SHA'
  
  # Deploy to Cloud Run
  - name: 'gcr.io/google.com/cloudsdktool/cloud-sdk'
    entrypoint: 'gcloud'
    args:
      - 'run'
      - 'deploy'
      - 'patron-api'
      - '--image'
      - 'gcr.io/$PROJECT_ID/patron-api:$COMMIT_SHA'
      - '--region'
      - 'us-central1'
      - '--platform'
      - 'managed'

images:
  - 'gcr.io/$PROJECT_ID/patron-api:$COMMIT_SHA'
  - 'gcr.io/$PROJECT_ID/patron-api:latest'

options:
  machineType: 'N1_HIGHCPU_8'
  logging: CLOUD_LOGGING_ONLY
```

### 9.2 GitHub Actions Integration

**.github/workflows/deploy.yml**:
```yaml
name: Deploy to Cloud Run

on:
  push:
    branches:
      - main

env:
  PROJECT_ID: patron-477615
  REGION: us-central1
  SERVICE: patron-api

jobs:
  deploy:
    runs-on: ubuntu-latest
    
    steps:
    - uses: actions/checkout@v3
    
    - name: Authenticate to Google Cloud
      uses: google-github-actions/auth@v1
      with:
        credentials_json: ${{ secrets.GCP_SA_KEY }}
    
    - name: Set up Cloud SDK
      uses: google-github-actions/setup-gcloud@v1
    
    - name: Build and Push
      run: |
        gcloud builds submit --tag gcr.io/$PROJECT_ID/$SERVICE:$GITHUB_SHA
    
    - name: Deploy to Cloud Run
      run: |
        gcloud run deploy $SERVICE \
          --image gcr.io/$PROJECT_ID/$SERVICE:$GITHUB_SHA \
          --region $REGION \
          --platform managed
```

### 9.3 Blue-Green Deployment

```bash
# Deploy new version with traffic split
gcloud run deploy patron-api \
  --image gcr.io/patron-477615/patron-api:v2 \
  --region=us-central1 \
  --no-traffic

# Gradually shift traffic
gcloud run services update-traffic patron-api \
  --region=us-central1 \
  --to-revisions=patron-api-v2=10

# Monitor metrics, then shift more traffic
gcloud run services update-traffic patron-api \
  --region=us-central1 \
  --to-revisions=patron-api-v2=50

# Full cutover
gcloud run services update-traffic patron-api \
  --region=us-central1 \
  --to-latest
```

---

## 10. Cost Optimization

### 10.1 Cost Breakdown

**Cloud Run Pricing** (us-central1):
- CPU: $0.00002400 per vCPU-second
- Memory: $0.00000250 per GiB-second
- Requests: $0.40 per million requests
- Free tier: 2 million requests/month

**Estimated Monthly Costs** (1000 active users):
```
patron-api:
- Requests: 10M/month = $4.00
- CPU: 100 vCPU-hours = $8.64
- Memory: 50 GiB-hours = $0.45
- Total: ~$13/month

patron-worker:
- CPU: 200 vCPU-hours = $17.28
- Memory: 200 GiB-hours = $1.80
- Total: ~$19/month

patron-ui:
- Requests: 5M/month = $2.00
- CPU: 50 vCPU-hours = $4.32
- Memory: 25 GiB-hours = $0.23
- Total: ~$7/month

Other Services:
- Firestore: ~$10/month
- Pub/Sub: ~$5/month
- Cloud Storage: ~$5/month
- BigQuery: ~$10/month

TOTAL: ~$70/month
```

### 10.2 Cost Optimization Strategies

**1. Set Min Instances to 0**:
```bash
# Scale to zero when idle
gcloud run services update patron-api \
  --region=us-central1 \
  --min-instances=0
```

**2. Use CPU Throttling**:
```bash
# Throttle CPU when not processing requests
gcloud run services update patron-api \
  --region=us-central1 \
  --cpu-throttling
```

**3. Optimize Container Size**:
- Use slim base images
- Multi-stage builds
- Remove unnecessary dependencies

**4. Implement Caching**:
- Cache Firestore queries
- Cache API responses
- Use CDN for static assets

**5. Batch Operations**:
```python
# Batch Firestore writes
batch = db.batch()
for item in items:
    ref = db.collection('items').document()
    batch.set(ref, item)
batch.commit()
```

**6. Use Committed Use Discounts**:
```bash
# 1-year commitment for 37% discount
# 3-year commitment for 55% discount
```

### 10.3 Cost Monitoring

**Set Budget Alerts**:
```bash
gcloud billing budgets create \
  --billing-account=BILLING_ACCOUNT_ID \
  --display-name="Patron Monthly Budget" \
  --budget-amount=100 \
  --threshold-rule=percent=50 \
  --threshold-rule=percent=90 \
  --threshold-rule=percent=100
```

**View Cost Breakdown**:
```bash
# Export billing data to BigQuery
gcloud billing accounts get-iam-policy BILLING_ACCOUNT_ID

# Query costs
bq query --use_legacy_sql=false '
SELECT
  service.description,
  SUM(cost) as total_cost
FROM `patron-477615.billing_export.gcp_billing_export_v1_*`
WHERE _TABLE_SUFFIX BETWEEN "20250101" AND "20250131"
GROUP BY service.description
ORDER BY total_cost DESC
'
```

---

## 11. Troubleshooting

### 11.1 Common Issues

**Issue: Cold Start Latency**

Solution:
```bash
# Set min instances to 1
gcloud run services update patron-api \
  --region=us-central1 \
  --min-instances=1

# Enable CPU boost
gcloud run services update patron-api \
  --region=us-central1 \
  --cpu-boost
```

**Issue: 503 Service Unavailable**

Causes:
- Container startup timeout
- Health check failures
- Resource limits exceeded

Solution:
```bash
# Increase timeout
gcloud run services update patron-api \
  --region=us-central1 \
  --timeout=300s

# Increase memory
gcloud run services update patron-api \
  --region=us-central1 \
  --memory=1Gi
```

**Issue: Pub/Sub Messages Not Processing**

Solution:
```bash
# Check subscription
gcloud pubsub subscriptions describe negotiate-task-sub

# Pull messages manually
gcloud pubsub subscriptions pull negotiate-task-sub --limit=5

# Check worker logs
gcloud run services logs read patron-worker --region=us-central1 --limit=50

# Verify IAM permissions
gcloud run services get-iam-policy patron-worker --region=us-central1
```

**Issue: High Memory Usage**

Solution:
```python
# Implement memory profiling
import tracemalloc

tracemalloc.start()

# Your code here

snapshot = tracemalloc.take_snapshot()
top_stats = snapshot.statistics('lineno')

for stat in top_stats[:10]:
    print(stat)
```

### 11.2 Debugging Commands

```bash
# View service details
gcloud run services describe patron-api --region=us-central1

# List revisions
gcloud run revisions list --service=patron-api --region=us-central1

# View revision details
gcloud run revisions describe REVISION_NAME --region=us-central1

# Stream logs
gcloud run services logs tail patron-api --region=us-central1

# Execute command in container (for debugging)
gcloud run services proxy patron-api --region=us-central1

# Test locally with Cloud Run emulator
gcloud beta code dev
```

### 11.3 Performance Profiling

**Enable Cloud Profiler**:
```python
import googlecloudprofiler

googlecloudprofiler.start(
    service='patron-api',
    service_version='1.0.0',
    verbose=3
)
```

**View Profiles**:
```bash
# Open Cloud Console > Profiler
# https://console.cloud.google.com/profiler
```

---

## 12. Best Practices Summary

### DO ✅

1. **Use Service Accounts** with minimal permissions
2. **Implement Health Checks** for reliability
3. **Enable Structured Logging** for debugging
4. **Set Resource Limits** (CPU, memory)
5. **Use Secrets Manager** for sensitive data
6. **Implement Retry Logic** with exponential backoff
7. **Monitor Key Metrics** (latency, errors, costs)
8. **Use Traffic Splitting** for safe deployments
9. **Implement Caching** to reduce costs
10. **Test Locally** before deploying

### DON'T ❌

1. **Don't Store State** in containers (use Firestore)
2. **Don't Hard-Code Secrets** in code or images
3. **Don't Ignore Cold Starts** (use min instances for critical services)
4. **Don't Skip Error Handling** (implement proper try-catch)
5. **Don't Use Blocking I/O** (use async/await)
6. **Don't Forget Timeouts** (set appropriate limits)
7. **Don't Deploy Without Testing** (use staging environment)
8. **Don't Ignore Costs** (monitor and optimize)
9. **Don't Use Large Container Images** (optimize size)
10. **Don't Skip Security Reviews** (audit IAM regularly)

---

## Conclusion

This guide provides everything needed to deploy Patron on Google Cloud Run with production-grade reliability, security, and performance. Key takeaways:

1. **Cloud Run's three resource types** (Service, Job, Worker Pool) perfectly match Patron's architecture
2. **GCP services integration** (Firestore, Pub/Sub, Storage, BigQuery) provides complete backend infrastructure
3. **Serverless benefits** (autoscaling, pay-per-use, zero maintenance) make Cloud Run ideal for Patron
4. **Proper monitoring and logging** ensure production reliability
5. **Security best practices** protect user data and API access

**Next Steps**:
1. Complete prerequisites and enable APIs
2. Deploy services using provided commands
3. Configure Pub/Sub subscriptions
4. Set up monitoring and alerts
5. Test end-to-end workflows
6. Optimize based on metrics

**Resources**:
- [Cloud Run Documentation](https://cloud.google.com/run/docs)
- [Firestore Documentation](https://cloud.google.com/firestore/docs)
- [Pub/Sub Documentation](https://cloud.google.com/pubsub/docs)
- [Cloud Build Documentation](https://cloud.google.com/build/docs)

---

**Document Version:** 1.0.0  
**Last Updated:** November 8, 2025  
**Project:** patron-477615  
**Maintained by:** Patron DevOps Team
