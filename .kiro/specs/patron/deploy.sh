#!/bin/bash

# Patron Cloud Run Deployment Script
# Automates the complete deployment process

set -e  # Exit on error

# Configuration
PROJECT_ID="patron-477615"
REGION="us-central1"
SERVICES=("patron-api" "patron-worker" "patron-ui")

echo "🚀 Starting Patron deployment to Cloud Run..."
echo "Project: $PROJECT_ID"
echo "Region: $REGION"
echo ""

# Step 1: Enable APIs
echo "📦 Enabling required APIs..."
gcloud services enable run.googleapis.com \
  firestore.googleapis.com \
  pubsub.googleapis.com \
  storage.googleapis.com \
  bigquery.googleapis.com \
  secretmanager.googleapis.com \
  cloudbuild.googleapis.com \
  artifactregistry.googleapis.com \
  aiplatform.googleapis.com \
  --project=$PROJECT_ID

echo "✅ APIs enabled"
echo ""

# Step 2: Create Service Accounts
echo "👤 Creating service accounts..."

gcloud iam service-accounts create patron-api \
  --display-name="Patron API Service Account" \
  --project=$PROJECT_ID || echo "patron-api service account already exists"

gcloud iam service-accounts create patron-worker \
  --display-name="Patron Worker Service Account" \
  --project=$PROJECT_ID || echo "patron-worker service account already exists"

echo "✅ Service accounts created"
echo ""

# Step 3: Grant IAM Permissions
echo "🔐 Granting IAM permissions..."

# API permissions
gcloud projects add-iam-policy-binding $PROJECT_ID \
  --member="serviceAccount:patron-api@$PROJECT_ID.iam.gserviceaccount.com" \
  --role="roles/datastore.user" --quiet

gcloud projects add-iam-policy-binding $PROJECT_ID \
  --member="serviceAccount:patron-api@$PROJECT_ID.iam.gserviceaccount.com" \
  --role="roles/pubsub.publisher" --quiet

# Worker permissions
gcloud projects add-iam-policy-binding $PROJECT_ID \
  --member="serviceAccount:patron-worker@$PROJECT_ID.iam.gserviceaccount.com" \
  --role="roles/datastore.user" --quiet

gcloud projects add-iam-policy-binding $PROJECT_ID \
  --member="serviceAccount:patron-worker@$PROJECT_ID.iam.gserviceaccount.com" \
  --role="roles/pubsub.subscriber" --quiet

gcloud projects add-iam-policy-binding $PROJECT_ID \
  --member="serviceAccount:patron-worker@$PROJECT_ID.iam.gserviceaccount.com" \
  --role="roles/storage.objectAdmin" --quiet

gcloud projects add-iam-policy-binding $PROJECT_ID \
  --member="serviceAccount:patron-worker@$PROJECT_ID.iam.gserviceaccount.com" \
  --role="roles/aiplatform.user" --quiet

echo "✅ IAM permissions granted"
echo ""

# Step 4: Create Pub/Sub Topics
echo "📨 Creating Pub/Sub topics..."

TOPICS=("negotiate-task" "analyze-contract" "research-company" "prospect-company" "email-received" "patron-dead-letter")

for topic in "${TOPICS[@]}"; do
  gcloud pubsub topics create $topic --project=$PROJECT_ID || echo "$topic already exists"
done

echo "✅ Pub/Sub topics created"
echo ""

# Step 5: Create Cloud Storage Buckets
echo "🪣 Creating Cloud Storage buckets..."

BUCKETS=("patron-contracts" "patron-attachments" "patron-uploads" "patron-exports")

for bucket in "${BUCKETS[@]}"; do
  gsutil mb -p $PROJECT_ID -c STANDARD -l $REGION gs://$bucket || echo "$bucket already exists"
done

echo "✅ Cloud Storage buckets created"
echo ""

# Step 6: Create BigQuery Dataset
echo "📊 Creating BigQuery dataset..."

bq mk --dataset --location=$REGION $PROJECT_ID:patron_analytics || echo "Dataset already exists"

# Create tables
bq mk --table $PROJECT_ID:patron_analytics.deals \
  deal_id:STRING,user_id:STRING,brand_name:STRING,offer_amount:FLOAT64,status:STRING,created_at:TIMESTAMP,updated_at:TIMESTAMP,negotiation_rounds:INT64,final_amount:FLOAT64 \
  || echo "deals table already exists"

bq mk --table $PROJECT_ID:patron_analytics.agent_executions \
  execution_id:STRING,agent_name:STRING,deal_id:STRING,started_at:TIMESTAMP,completed_at:TIMESTAMP,duration_ms:INT64,status:STRING,error_message:STRING \
  || echo "agent_executions table already exists"

echo "✅ BigQuery dataset created"
echo ""

# Step 7: Build and Deploy Services
echo "🏗️  Building and deploying services..."

# Deploy patron-api
echo "Deploying patron-api..."
gcloud run deploy patron-api \
  --image gcr.io/$PROJECT_ID/patron-api:latest \
  --platform managed \
  --region $REGION \
  --service-account patron-api@$PROJECT_ID.iam.gserviceaccount.com \
  --allow-unauthenticated \
  --port 8080 \
  --memory 512Mi \
  --cpu 1 \
  --timeout 60s \
  --min-instances 0 \
  --max-instances 10 \
  --concurrency 80 \
  --set-env-vars="GOOGLE_CLOUD_PROJECT=$PROJECT_ID,ENVIRONMENT=production" \
  --quiet

# Deploy patron-worker
echo "Deploying patron-worker..."
gcloud run deploy patron-worker \
  --image gcr.io/$PROJECT_ID/patron-worker:latest \
  --platform managed \
  --region $REGION \
  --service-account patron-worker@$PROJECT_ID.iam.gserviceaccount.com \
  --no-allow-unauthenticated \
  --port 8080 \
  --memory 1Gi \
  --cpu 2 \
  --timeout 300s \
  --min-instances 0 \
  --max-instances 5 \
  --concurrency 1 \
  --set-env-vars="GOOGLE_CLOUD_PROJECT=$PROJECT_ID,ENVIRONMENT=production" \
  --quiet

# Deploy patron-ui
echo "Deploying patron-ui..."
API_URL=$(gcloud run services describe patron-api --region=$REGION --format='value(status.url)')

gcloud run deploy patron-ui \
  --image gcr.io/$PROJECT_ID/patron-ui:latest \
  --platform managed \
  --region $REGION \
  --allow-unauthenticated \
  --port 3000 \
  --memory 512Mi \
  --cpu 1 \
  --timeout 60s \
  --min-instances 0 \
  --max-instances 5 \
  --set-env-vars="NEXT_PUBLIC_API_URL=$API_URL" \
  --quiet

echo "✅ Services deployed"
echo ""

# Step 8: Configure Pub/Sub Subscriptions
echo "🔗 Configuring Pub/Sub subscriptions..."

WORKER_URL=$(gcloud run services describe patron-worker --region=$REGION --format='value(status.url)')

# Create subscriptions
gcloud pubsub subscriptions create negotiate-task-sub \
  --topic=negotiate-task \
  --push-endpoint="$WORKER_URL/pubsub/negotiate" \
  --ack-deadline=300 \
  --message-retention-duration=7d \
  --dead-letter-topic=patron-dead-letter \
  --max-delivery-attempts=5 \
  --project=$PROJECT_ID || echo "negotiate-task-sub already exists"

gcloud pubsub subscriptions create analyze-contract-sub \
  --topic=analyze-contract \
  --push-endpoint="$WORKER_URL/pubsub/analyze" \
  --ack-deadline=300 \
  --project=$PROJECT_ID || echo "analyze-contract-sub already exists"

gcloud pubsub subscriptions create research-company-sub \
  --topic=research-company \
  --push-endpoint="$WORKER_URL/pubsub/research" \
  --ack-deadline=300 \
  --project=$PROJECT_ID || echo "research-company-sub already exists"

gcloud pubsub subscriptions create prospect-company-sub \
  --topic=prospect-company \
  --push-endpoint="$WORKER_URL/pubsub/prospect" \
  --ack-deadline=300 \
  --project=$PROJECT_ID || echo "prospect-company-sub already exists"

# Grant Pub/Sub permission to invoke worker
PROJECT_NUMBER=$(gcloud projects describe $PROJECT_ID --format='value(projectNumber)')

gcloud run services add-iam-policy-binding patron-worker \
  --region=$REGION \
  --member="serviceAccount:service-$PROJECT_NUMBER@gcp-sa-pubsub.iam.gserviceaccount.com" \
  --role="roles/run.invoker" \
  --quiet

echo "✅ Pub/Sub subscriptions configured"
echo ""

# Step 9: Display Service URLs
echo "🎉 Deployment complete!"
echo ""
echo "Service URLs:"
echo "============="

for service in "${SERVICES[@]}"; do
  URL=$(gcloud run services describe $service --region=$REGION --format='value(status.url)')
  echo "$service: $URL"
done

echo ""
echo "Next Steps:"
echo "1. Configure secrets in Secret Manager"
echo "2. Set up OAuth credentials for Gmail"
echo "3. Deploy frontend assets"
echo "4. Test end-to-end workflows"
echo "5. Set up monitoring alerts"
echo ""
echo "View logs: gcloud run services logs read patron-api --region=$REGION"
echo "View services: gcloud run services list --region=$REGION"
echo ""
echo "✨ Happy deploying!"
