# Patron Deployment Summary

Quick reference for deploying Patron to Google Cloud Run.

---

## 📋 Prerequisites Checklist

- [ ] Google Cloud account with billing enabled
- [ ] Project ID: `patron-477615`
- [ ] gcloud CLI installed and authenticated
- [ ] Docker installed (for local builds)
- [ ] Git repository set up

---

## 🏗️ Architecture Overview

```
patron-ui (Service)          patron-api (Service)          patron-worker (Worker Pool)
     ↓                              ↓                              ↓
  Next.js                        FastAPI                      ADK Agents
  Port 3000                      Port 8080                    Pub/Sub Consumer
     ↓                              ↓                              ↓
     └──────────────────────────────┴──────────────────────────────┘
                                    ↓
                    ┌───────────────┼───────────────┐
                    ↓               ↓               ↓
                Firestore        Pub/Sub      Cloud Storage
                                    ↓
                                BigQuery
```

---

## 🚀 Quick Deploy (5 Minutes)

### Option 1: Automated Script

```bash
# Clone repository
git clone https://github.com/your-org/patron.git
cd patron

# Make script executable
chmod +x .kiro/specs/patron/deploy.sh

# Run deployment
./.kiro/specs/patron/deploy.sh
```

### Option 2: Manual Deployment

```bash
# 1. Set project
gcloud config set project patron-477615

# 2. Enable APIs
gcloud services enable run.googleapis.com firestore.googleapis.com pubsub.googleapis.com

# 3. Deploy API
gcloud run deploy patron-api \
  --image gcr.io/patron-477615/patron-api:latest \
  --region us-central1 \
  --allow-unauthenticated

# 4. Deploy Worker
gcloud run deploy patron-worker \
  --image gcr.io/patron-477615/patron-worker:latest \
  --region us-central1 \
  --no-allow-unauthenticated

# 5. Deploy UI
gcloud run deploy patron-ui \
  --image gcr.io/patron-477615/patron-ui:latest \
  --region us-central1 \
  --allow-unauthenticated
```

---

## 📦 GCP Services Used

| Service | Purpose | Cost (Est.) |
|---------|---------|-------------|
| Cloud Run | Host API, Worker, UI | $40/month |
| Firestore | Database | $10/month |
| Pub/Sub | Event messaging | $5/month |
| Cloud Storage | File storage | $5/month |
| BigQuery | Analytics | $10/month |
| Secret Manager | Secrets | $1/month |
| **Total** | | **~$70/month** |

---

## 🔧 Configuration

### Environment Variables

**patron-api**:
```bash
GOOGLE_CLOUD_PROJECT=patron-477615
ENVIRONMENT=production
FIRESTORE_DATABASE=(default)
```

**patron-worker**:
```bash
GOOGLE_CLOUD_PROJECT=patron-477615
GEMINI_MODEL=gemini-2.0-flash-exp
```

**patron-ui**:
```bash
NEXT_PUBLIC_API_URL=https://patron-api-HASH-uc.a.run.app
```

### Secrets (Secret Manager)

```bash
# Create secrets
echo -n "YOUR_SECRET" | gcloud secrets create SECRET_NAME --data-file=-

# Required secrets:
- gmail-client-secret
- serpapi-key
- hunter-io-key
# Note: Google Cloud TTS uses native GCP auth, no API key needed!
```

---

## 📊 Monitoring

### View Logs
```bash
# API logs
gcloud run services logs read patron-api --region=us-central1 --limit=50

# Worker logs
gcloud run services logs read patron-worker --region=us-central1 --limit=50

# Stream logs
gcloud run services logs tail patron-api --region=us-central1
```

### View Metrics
```bash
# List services
gcloud run services list --region=us-central1

# Describe service
gcloud run services describe patron-api --region=us-central1

# View revisions
gcloud run revisions list --service=patron-api --region=us-central1
```

### Cloud Console
- Logs: https://console.cloud.google.com/logs
- Monitoring: https://console.cloud.google.com/monitoring
- Cloud Run: https://console.cloud.google.com/run

---

## 🔄 Update Deployment

### Update Single Service
```bash
# Build new image
gcloud builds submit --tag gcr.io/patron-477615/patron-api:v2

# Deploy with traffic split
gcloud run deploy patron-api \
  --image gcr.io/patron-477615/patron-api:v2 \
  --region us-central1 \
  --no-traffic

# Gradually shift traffic
gcloud run services update-traffic patron-api \
  --region=us-central1 \
  --to-revisions=patron-api-v2=50

# Full cutover
gcloud run services update-traffic patron-api \
  --region=us-central1 \
  --to-latest
```

### Rollback
```bash
# List revisions
gcloud run revisions list --service=patron-api --region=us-central1

# Rollback to previous
gcloud run services update-traffic patron-api \
  --region=us-central1 \
  --to-revisions=PREVIOUS_REVISION=100
```

---

## 🐛 Troubleshooting

### Service Not Starting
```bash
# Check logs
gcloud run services logs read patron-api --region=us-central1 --limit=100

# Check service status
gcloud run services describe patron-api --region=us-central1

# Common issues:
- Container port mismatch (check Dockerfile EXPOSE)
- Missing environment variables
- Health check failures
- Insufficient memory/CPU
```

### Pub/Sub Not Working
```bash
# Check subscription
gcloud pubsub subscriptions describe negotiate-task-sub

# Pull messages manually
gcloud pubsub subscriptions pull negotiate-task-sub --limit=5

# Check dead letter queue
gcloud pubsub subscriptions pull patron-dead-letter-sub --limit=10

# Verify IAM permissions
gcloud run services get-iam-policy patron-worker --region=us-central1
```

### High Costs
```bash
# View billing
gcloud billing accounts list

# Check resource usage
gcloud monitoring dashboards list

# Optimize:
- Set min-instances=0
- Enable CPU throttling
- Implement caching
- Use smaller container images
```

---

## 📚 Documentation Links

- **Cloud Run Deployment Guide**: [cloud-run-deployment-guide.md](./cloud-run-deployment-guide.md)
- **ADK Implementation Guide**: [adk-implementation-guide.md](./adk-implementation-guide.md)
- **Implementation Checklist**: [IMPLEMENTATION-CHECKLIST.md](./IMPLEMENTATION-CHECKLIST.md)
- **Requirements**: [requirements.md](./requirements.md)
- **UX/UI Design System**: [ux-ui-design-system.md](./ux-ui-design-system.md)

---

## ✅ Post-Deployment Checklist

- [ ] All services deployed and running
- [ ] Pub/Sub subscriptions configured
- [ ] Secrets created in Secret Manager
- [ ] Firestore security rules applied
- [ ] OAuth credentials configured
- [ ] Monitoring alerts set up
- [ ] Cost budget alerts configured
- [ ] End-to-end testing completed
- [ ] Documentation updated
- [ ] Team trained on deployment process

---

## 🎯 Success Criteria

**Deployment is successful when**:
- ✅ All 3 services show "Ready" status
- ✅ API health check returns 200
- ✅ UI loads without errors
- ✅ Pub/Sub messages are processed
- ✅ Firestore reads/writes work
- ✅ Logs show no critical errors
- ✅ Test deal workflow completes

---

## 🆘 Support

**Issues?**
1. Check logs first
2. Review troubleshooting section
3. Consult full deployment guide
4. Check GCP status page
5. Contact team lead

**Useful Commands**:
```bash
# Quick health check
curl $(gcloud run services describe patron-api --region=us-central1 --format='value(status.url)')/health

# View all services
gcloud run services list --region=us-central1

# Delete service (careful!)
gcloud run services delete SERVICE_NAME --region=us-central1
```

---

**Ready to deploy? Run the automated script or follow the manual steps above!** 🚀
