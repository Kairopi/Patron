# Patron Implementation Checklist

Quick reference for building Patron from scratch.

---

## Phase 1: Setup (Day 1)

### Google Cloud Setup
- [ ] Create GCP project: `patron-477615`
- [ ] Enable APIs:
  - [ ] Cloud Run API
  - [ ] Firestore API
  - [ ] Pub/Sub API
  - [ ] Gmail API
  - [ ] Vertex AI API
- [ ] Set up billing
- [ ] Create service accounts with appropriate roles

### Local Development
- [ ] Install Python 3.11+
- [ ] Install Google ADK: `pip install google-adk`
- [ ] Install gcloud CLI
- [ ] Authenticate: `gcloud auth login`
- [ ] Set project: `gcloud config set project patron-477615`

### Repository Structure
- [ ] Create project structure (see ADK guide section 4.1)
- [ ] Initialize git repository
- [ ] Create requirements.txt
- [ ] Create Dockerfile
- [ ] Create ADK config file

---

## Phase 2: Core Agents (Days 2-3)

### Priority 1: Essential Agents
- [ ] **CoordinatorAgent** (LlmAgent) - Central orchestrator
- [ ] **IngestionAgent** (CustomAgent) - Read Gmail
- [ ] **TriageAgent** (LlmAgent) - Classify emails
- [ ] **PolicyAgent** (CustomAgent) - Read Firestore policies

### Priority 2: Negotiation Workflow
- [ ] **DraftingAgent** (LlmAgent) - Generate emails
- [ ] **CriticAgent** (LlmAgent) - Validate drafts
- [ ] **ReviewLoop** (LoopAgent) - Writer-Critic pattern
- [ ] **SendAgent** (CustomAgent) - Send via Gmail
- [ ] **NegotiationAgent** (SequentialAgent) - Orchestrate workflow

### Priority 3: Advanced Features
- [ ] **ContractCriticAgent** (LlmAgent) - Analyze PDFs
- [ ] **ResearchAgent** (ParallelAgent) - Company intelligence
- [ ] **ProspectingAgent** (SequentialAgent) - Outbound outreach
- [ ] **KAI Agent** (LlmAgent) - Voice assistant

---

## Phase 3: Infrastructure (Day 4)

### Firestore Setup
- [ ] Create database
- [ ] Define collections structure:
  - [ ] users/{userId}/policies
  - [ ] users/{userId}/deals
  - [ ] users/{userId}/profile
  - [ ] users/{userId}/wishlist
  - [ ] users/{userId}/audit_logs
- [ ] Create indexes for queries
- [ ] Implement security rules

### Pub/Sub Setup
- [ ] Create topics:
  - [ ] negotiate-task
  - [ ] analyze-contract
  - [ ] email-received
- [ ] Create subscriptions with push endpoints
- [ ] Configure dead letter queues

### Gmail API Setup
- [ ] Create OAuth 2.0 credentials
- [ ] Configure consent screen
- [ ] Set up redirect URIs
- [ ] Test OAuth flow

---

## Phase 4: Deployment (Day 5)

### Deploy Services
- [ ] Deploy API service:
  ```bash
  adk deploy cloud_run --config config/adk_config.yaml --service api
  ```
- [ ] Deploy Worker service:
  ```bash
  adk deploy cloud_run --config config/adk_config.yaml --service worker
  ```
- [ ] Deploy UI service:
  ```bash
  adk deploy cloud_run --config config/adk_config.yaml --service ui
  ```

### Configure Services
- [ ] Set environment variables
- [ ] Configure service accounts
- [ ] Set up Cloud Run invoker permissions
- [ ] Configure custom domains (optional)

### Testing
- [ ] Test API endpoints
- [ ] Test Pub/Sub message flow
- [ ] Test Gmail integration
- [ ] Test agent workflows end-to-end

---

## Phase 5: Frontend (Days 6-7)

### Mission Control UI
- [ ] Set up Next.js project
- [ ] Implement authentication
- [ ] Build dashboard layout
- [ ] Create deal cards component
- [ ] Implement real-time WebSocket updates
- [ ] Build policy editor
- [ ] Create analytics dashboard
- [ ] Implement voice UI (KAI)

### Key Pages
- [ ] Dashboard (deal cards, activity feed)
- [ ] Deal detail view
- [ ] Outbound queue
- [ ] Analytics
- [ ] Profile editor
- [ ] Settings

---

## Phase 6: Testing & Polish (Day 8)

### Testing
- [ ] Unit tests for each agent
- [ ] Integration tests for workflows
- [ ] End-to-end tests
- [ ] Load testing
- [ ] Security testing

### Monitoring
- [ ] Set up Cloud Logging
- [ ] Create dashboards in Cloud Monitoring
- [ ] Set up alerts for errors
- [ ] Monitor agent execution times
- [ ] Track API quotas

### Demo Preparation
- [ ] Create demo mode with mock data
- [ ] Prepare demo script
- [ ] Test all features
- [ ] Record demo video
- [ ] Prepare presentation slides

---

## Critical Path Items

**Must Have for MVP**:
1. ✅ CoordinatorAgent
2. ✅ TriageAgent  
3. ✅ NegotiationAgent (with sub-agents)
4. ✅ Basic UI (dashboard + deal cards)
5. ✅ Gmail integration
6. ✅ Firestore integration

**Nice to Have**:
- ContractCriticAgent
- ResearchAgent
- ProspectingAgent
- KAI Voice Assistant
- Analytics dashboard
- Demo mode

**Can Skip for Hackathon**:
- Advanced analytics
- Mobile optimization
- Custom domains
- Extensive error handling
- Performance optimization

---

## Quick Commands Reference

```bash
# Deploy all services
adk deploy cloud_run --config config/adk_config.yaml --all

# View logs
gcloud run services logs read patron-api --limit=50

# Update environment variables
gcloud run services update patron-api --set-env-vars="KEY=VALUE"

# Test locally
python -m agents.coordinator

# Run tests
pytest tests/

# Build and push Docker image
gcloud builds submit --tag gcr.io/patron-477615/patron-api
```

---

## Time Estimates

| Phase | Duration | Priority |
|-------|----------|----------|
| Setup | 4 hours | Critical |
| Core Agents | 12 hours | Critical |
| Infrastructure | 8 hours | Critical |
| Deployment | 4 hours | Critical |
| Frontend | 16 hours | High |
| Testing & Polish | 8 hours | Medium |
| **Total** | **52 hours** | **~7 days** |

---

## Success Criteria

**Minimum Viable Demo**:
- [ ] User can connect Gmail
- [ ] System detects sponsorship emails
- [ ] Agent negotiates autonomously
- [ ] User can review and approve
- [ ] Dashboard shows live agent activity

**Impressive Demo**:
- [ ] All above +
- [ ] Contract analysis with red flags
- [ ] Outbound prospecting
- [ ] Voice assistant (KAI)
- [ ] Real-time WebSocket updates
- [ ] Analytics dashboard

---

**Ready to build? Start with Phase 1!**
