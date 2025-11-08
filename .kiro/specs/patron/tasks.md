# Patron Implementation Task List
## Ultra-Detailed Implementation Plan

---

## Overview

This task list provides a comprehensive, step-by-step implementation plan for the Patron autonomous multi-agent sponsorship management system. The plan is organized into 10 major phases, covering infrastructure setup, agent development, frontend implementation, testing, and deployment.

**Total Estimated Time:** 8-12 weeks  
**Team Size:** 3-5 developers  
**Complexity:** High  

---

## Task Status Legend

- `[ ]` Not started
- `[x]` Completed
- `*` Optional task (can be skipped for MVP)

---

## Phase 1: GCP Infrastructure & Project Setup

- [ ] 1. Initialize GCP Project and Enable Services
  - Create or verify GCP project `patron-477615`
  - Enable all required GCP APIs (Cloud Run, Firestore, Pub/Sub, etc.)
  - Create service accounts with appropriate IAM roles
  - _Requirements: 22, 25, 26_

- [ ] 1.1 Create or verify GCP project `patron-477615`
  - Use `gcloud projects create patron-477615` or verify existing project
  - Set billing account for the project
  - _Requirements: 25_

- [ ] 1.2 Enable required GCP APIs
  - Enable Cloud Run API: `gcloud services enable run.googleapis.com`
  - Enable Firestore API: `gcloud services enable firestore.googleapis.com`
  - Enable Pub/Sub API: `gcloud services enable pubsub.googleapis.com`
  - Enable Cloud Storage API: `gcloud services enable storage.googleapis.com`
  - Enable BigQuery API: `gcloud services enable bigquery.googleapis.com`
  - Enable Secret Manager API: `gcloud services enable secretmanager.googleapis.com`
  - Enable Cloud Build API: `gcloud services enable cloudbuild.googleapis.com`
  - Enable Artifact Registry API: `gcloud services enable artifactregistry.googleapis.com`
  - Enable AI Platform API: `gcloud services enable aiplatform.googleapis.com`
  - Enable Gmail API: `gcloud services enable gmail.googleapis.com`
  - Enable Text-to-Speech API: `gcloud services enable texttospeech.googleapis.com`
  - _Requirements: 25, 26_

- [ ] 1.3 Create service accounts with appropriate IAM roles
  - Create `patron-api` service account for API service
  - Create `patron-worker` service account for worker service
  - Grant `roles/datastore.user` to both service accounts
  - Grant `roles/pubsub.publisher` to patron-api
  - Grant `roles/pubsub.subscriber` to patron-worker
  - Grant `roles/storage.objectAdmin` to patron-worker
  - Grant `roles/aiplatform.user` to patron-worker
  - Grant `roles/cloudtexttospeech.user` to patron-api
  - _Requirements: 22, 25_


- [ ] 2. Set Up Firestore Database
  - Create Firestore database in Native mode
  - Define Firestore collections schema
  - Create composite indexes for efficient queries
  - Implement Firestore security rules
  - _Requirements: 22, 23_

- [ ] 2.1 Create Firestore database in Native mode
  - Create database in `us-central1` region
  - Use command: `gcloud firestore databases create --location=us-central1`
  - _Requirements: 23_

- [ ] 2.2 Define Firestore collections schema
  - Document `users/{userId}` collection structure
  - Document `users/{userId}/policies/{policyId}` subcollection
  - Document `users/{userId}/deals/{dealId}` subcollection
  - Document `users/{userId}/profile/{profileId}` subcollection
  - Document `users/{userId}/wishlist/{companyId}` subcollection
  - Document `users/{userId}/audit_logs/{logId}` subcollection
  - _Requirements: 23_

- [ ] 2.3 Create composite indexes for efficient queries
  - Create index on `deals` collection: `status` (ASC) + `updated_at` (DESC)
  - Create index on `deals` collection: `user_id` (ASC) + `state` (ASC)
  - Create index on `wishlist` collection: `user_id` (ASC) + `status` (ASC)
  - Use `gcloud firestore indexes composite create` commands
  - _Requirements: 23_

- [ ] 2.4 Implement Firestore security rules
  - Create `firestore.rules` file with user-level data isolation
  - Allow read/write only if `request.auth.uid == userId`
  - Allow service account access for agents
  - Deploy rules: `firebase deploy --only firestore:rules`
  - _Requirements: 22, 23_

- [ ] 3. Set Up Pub/Sub Topics and Subscriptions
  - Create Pub/Sub topics for async workflows
  - Create push subscriptions for worker service
  - Configure dead letter queues
  - _Requirements: 24_

- [ ] 3.1 Create Pub/Sub topics
  - Create `negotiate-task` topic
  - Create `analyze-contract` topic
  - Create `research-company` topic
  - Create `prospect-company` topic
  - Create `email-received` topic
  - Create `patron-dead-letter` topic for failed messages
  - _Requirements: 24_

- [ ] 3.2 Create push subscriptions for worker service
  - Create `negotiate-task-sub` subscription with 300s ack deadline
  - Create `analyze-contract-sub` subscription
  - Create `research-company-sub` subscription
  - Create `prospect-company-sub` subscription
  - Set message retention to 7 days for all subscriptions
  - Configure dead letter policy with max 5 delivery attempts
  - _Requirements: 24_


- [ ] 4. Set Up Cloud Storage Buckets
  - Create Cloud Storage buckets for contracts, attachments, and uploads
  - Configure CORS for upload bucket
  - Set lifecycle policies
  - _Requirements: 6, 18, 38_

- [ ] 4.1 Create Cloud Storage buckets
  - Create `patron-contracts` bucket in `us-central1` for contract PDFs
  - Create `patron-attachments` bucket for email attachments
  - Create `patron-uploads` bucket for user portfolio files
  - Set lifecycle policy to delete files after 90 days
  - _Requirements: 6, 18_

- [ ] 4.2 Configure CORS for upload bucket
  - Create `cors.json` configuration file
  - Allow GET, PUT, POST methods from patron-ui domain
  - Apply CORS: `gsutil cors set cors.json gs://patron-uploads`
  - _Requirements: 38_

- [ ] 5. Set Up BigQuery for Analytics
  - Create BigQuery dataset
  - Create tables for deals, agent executions, negotiations, contracts, outreach
  - _Requirements: 40_

- [ ] 5.1 Create BigQuery dataset
  - Create `patron_analytics` dataset in `us-central1`
  - _Requirements: 40_

- [ ] 5.2 Create BigQuery tables
  - Create `deals` table with schema: deal_id, user_id, brand_name, offer_amount, status, created_at, updated_at, negotiation_rounds, final_amount
  - Create `agent_executions` table with schema: execution_id, agent_name, deal_id, started_at, completed_at, duration_ms, status, error_message
  - Create `negotiations` table for negotiation round tracking
  - Create `contracts` table for contract analysis results
  - Create `outreach` table for prospecting metrics
  - _Requirements: 40_

- [ ] 6. Set Up Secret Manager
  - Create secrets for API keys and credentials
  - Grant secret access to service accounts
  - _Requirements: 22, 27, 35, 36_

- [ ] 6.1 Create secrets for API keys and credentials
  - Create `gmail-client-secret` secret
  - Create `serpapi-key` secret for company research
  - Create `hunter-io-key` secret for email finding
  - Create `firecrawl-key` secret for web scraping
  - Create `jwt-secret` for user authentication
  - Create `encryption-key` for token encryption
  - _Requirements: 22, 27, 35, 36_

- [ ] 6.2 Grant secret access to service accounts
  - Grant `roles/secretmanager.secretAccessor` to patron-api for gmail-client-secret and jwt-secret
  - Grant `roles/secretmanager.secretAccessor` to patron-worker for all API keys
  - _Requirements: 22_


---

## Phase 2: Core Backend API Setup

- [ ] 7. Initialize FastAPI Project Structure
  - Create project directory structure
  - Set up FastAPI application
  - Implement Firestore client initialization
  - _Requirements: 23, 25, 30_

- [ ] 7.1 Create project directory structure
  - Create `patron-api/` directory
  - Create subdirectories: `api/`, `agents/`, `tools/`, `models/`, `config/`, `tests/`
  - Create `requirements.txt` with dependencies
  - Create `Dockerfile` for containerization
  - _Requirements: 25_

- [ ] 7.2 Set up FastAPI application
  - Create `api/main.py` with FastAPI app initialization
  - Configure CORS middleware for patron-ui domain
  - Add health check endpoint `/health`
  - Add startup/shutdown event handlers
  - Configure structured logging with Cloud Logging
  - _Requirements: 25, 30_

- [ ] 7.3 Implement Firestore client initialization
  - Create `models/firestore_client.py` with singleton Firestore client
  - Implement connection pooling
  - Add error handling and retry logic
  - _Requirements: 23_

- [ ] 8. Implement OAuth 2.0 Flow for Gmail
  - Create OAuth endpoints
  - Implement token encryption and storage
  - Create Gmail API client wrapper
  - _Requirements: 22, 27_

- [ ] 8.1 Create OAuth endpoints
  - Create `/auth/login` endpoint to redirect to Google OAuth
  - Create `/auth/callback` endpoint to handle OAuth callback
  - Implement token exchange and storage
  - _Requirements: 22, 27_

- [ ] 8.2 Implement token encryption and storage
  - Create encryption utilities using `encryption-key` from Secret Manager
  - Store encrypted refresh tokens in Firestore `users/{userId}` collection
  - Implement token refresh logic
  - _Requirements: 22, 27_

- [ ] 8.3 Create Gmail API client wrapper
  - Create `tools/gmail_tools.py` with Gmail service initialization
  - Implement automatic token refresh
  - Add rate limiting and retry logic
  - _Requirements: 27_


- [ ] 9. Implement Core API Endpoints
  - Create Deal CRUD endpoints
  - Create engagement endpoint
  - Create policy management endpoints
  - Create wishlist endpoints
  - Create analytics endpoints
  - _Requirements: 3, 4, 5, 19, 20, 21, 24, 31, 32, 40_

- [ ] 9.1 Create Deal CRUD endpoints
  - POST `/api/deals` - Create new deal
  - GET `/api/deals` - List user's deals with filtering
  - GET `/api/deals/:id` - Get deal details
  - PATCH `/api/deals/:id` - Update deal
  - DELETE `/api/deals/:id` - Delete deal
  - _Requirements: 19, 20_

- [ ] 9.2 Create engagement endpoint
  - POST `/api/deals/:id/engage` - Trigger negotiation workflow
  - Publish message to `negotiate-task` Pub/Sub topic
  - Return 202 Accepted immediately
  - _Requirements: 3, 5, 24_

- [ ] 9.3 Create policy management endpoints
  - GET `/api/policies` - Get user policies
  - PUT `/api/policies` - Update user policies
  - Validate policy data before saving
  - _Requirements: 4, 21_

- [ ] 9.4 Create wishlist endpoints
  - POST `/api/wishlist` - Add company to wishlist
  - GET `/api/wishlist` - List wishlist companies
  - DELETE `/api/wishlist/:id` - Remove company
  - Trigger ProspectingAgent when company added
  - _Requirements: 31, 32_

- [ ] 9.5 Create analytics endpoints
  - GET `/api/analytics/summary` - Get deal metrics
  - GET `/api/analytics/deals` - Get deal breakdown
  - GET `/api/analytics/outreach` - Get prospecting metrics
  - Query BigQuery for aggregated data
  - _Requirements: 40_

- [ ] 10. Implement WebSocket Server for Real-Time Updates
  - Set up Socket.io server
  - Implement event emission system
  - Add WebSocket reconnection handling
  - _Requirements: 37_

- [ ] 10.1 Set up Socket.io server
  - Install `python-socketio` and integrate with FastAPI
  - Create `/ws` WebSocket endpoint
  - Implement connection authentication
  - _Requirements: 37_

- [ ] 10.2 Implement event emission system
  - Create `emit_agent_status(deal_id, agent_name, action, status)` function
  - Create `emit_deal_update(deal_id, updates)` function
  - Implement room-based broadcasting (per user)
  - _Requirements: 37_

- [ ] 10.3 Add WebSocket reconnection handling
  - Implement automatic reconnection on disconnect
  - Send missed events on reconnection
  - _Requirements: 37_


---

## Phase 3: Agent Framework & Core Agents

- [ ] 11. Set Up Google ADK Framework
  - Install and configure ADK
  - Create agent base classes and utilities
  - _Requirements: 10, 26, 30_

- [ ] 11.1 Install and configure ADK
  - Install `google-adk` package
  - Create `config/adk_config.yaml` with project settings
  - Configure Gemini model settings (gemini-2.0-flash-exp)
  - _Requirements: 26_

- [ ] 11.2 Create agent base classes and utilities
  - Create `agents/__init__.py` with agent registry
  - Create `agents/base.py` with shared utilities
  - Implement logging decorator for all agent actions
  - _Requirements: 10, 30_

- [ ] 12. Implement CoordinatorAgent (LlmAgent)
  - Create CoordinatorAgent class
  - Define function declarations for delegation
  - Implement agent registry and routing
  - _Requirements: 10, 23_

- [ ] 12.1 Create CoordinatorAgent class
  - Create `agents/coordinator.py`
  - Implement LlmAgent with Gemini 2.0 Flash
  - Set temperature to 0.2 for consistent delegation
  - Define system instruction for task delegation
  - _Requirements: 10_

- [ ] 12.2 Define function declarations for delegation
  - Create `delegate_to_ingestion` function declaration
  - Create `delegate_to_triage` function declaration
  - Create `delegate_to_negotiation` function declaration
  - Create `delegate_to_research` function declaration
  - Create `delegate_to_contract_critic` function declaration
  - Create `delegate_to_prospecting` function declaration
  - Create `delegate_to_kai` function declaration
  - _Requirements: 10_

- [ ] 12.3 Implement agent registry and routing
  - Create agent registry dictionary
  - Implement function call execution logic
  - Add error handling for unknown agents
  - Log all delegations to Firestore audit_logs
  - _Requirements: 10, 23_

- [ ] 13. Implement IngestionAgent (CustomAgent)
  - Create IngestionAgent class
  - Implement read_gmail_thread tool
  - Add error handling and retry logic
  - _Requirements: 2, 11, 27, 29_

- [ ] 13.1 Create IngestionAgent class
  - Create `agents/ingestion.py`
  - Implement CustomAgent pattern
  - _Requirements: 11_

- [ ] 13.2 Implement read_gmail_thread tool
  - Create `@tool` decorated function
  - Retrieve thread using Gmail API
  - Extract headers (From, To, Subject, Date)
  - Parse body (handle HTML and plain text)
  - Clean and normalize text (remove tags, whitespace)
  - Extract attachment metadata
  - Return structured JSON
  - _Requirements: 2, 11, 27_

- [ ] 13.3 Add error handling and retry logic
  - Handle OAuth token refresh on 401
  - Implement exponential backoff for rate limits
  - Set 10-second timeout
  - Return partial data on errors
  - _Requirements: 27, 29_


- [ ] 14. Implement TriageAgent (LlmAgent)
  - Create TriageAgent class
  - Implement classify_email method
  - Add validation and confidence thresholds
  - _Requirements: 2, 12_

- [ ] 14.1 Create TriageAgent class
  - Create `agents/triage.py`
  - Implement LlmAgent with Gemini 2.0 Flash
  - Set temperature to 0.1 for consistent classification
  - Define system instruction for email classification
  - _Requirements: 12_

- [ ] 14.2 Implement classify_email method
  - Define classification types: spam, legitimate_offer, reply_to_negotiation, unrelated
  - Extract entities: brand_name, contact_email, offer_amount, proposed_deliverables, deadline
  - Normalize offer amounts to USD numeric values
  - Assign confidence scores (0.0-1.0)
  - Return structured JSON
  - _Requirements: 2, 12_

- [ ] 14.3 Add validation and confidence thresholds
  - Flag deals with confidence < 0.7 for manual review
  - Validate extracted entities
  - Handle multi-language emails with translation
  - _Requirements: 12_

---

## Phase 4: Negotiation System

- [ ] 15. Implement PolicyAgent (CustomAgent)
  - Create PolicyAgent class
  - Implement read_firestore_rules tool
  - _Requirements: 4, 14_

- [ ] 15.1 Create PolicyAgent class
  - Create `agents/policy.py`
  - Implement CustomAgent pattern
  - _Requirements: 14_

- [ ] 15.2 Implement read_firestore_rules tool
  - Create `@tool` decorated function
  - Query Firestore `users/{userId}/policies/default`
  - Return policy fields: min_rate, max_usage_rights_months, acceptable_deliverables, red_flag_terms
  - Return default conservative policies if not found
  - Implement caching for session duration
  - _Requirements: 4, 14_

- [ ] 16. Implement DraftingAgent (LlmAgent)
  - Create DraftingAgent class
  - Implement generate_draft method
  - Implement generate_outbound_email method
  - _Requirements: 5, 15, 32, 36_

- [ ] 16.1 Create DraftingAgent class
  - Create `agents/drafting.py`
  - Implement LlmAgent with Gemini 2.0 Flash
  - Set temperature to 0.3 for balanced creativity
  - Define system instruction for professional email writing
  - _Requirements: 15_

- [ ] 16.2 Implement generate_draft method
  - Accept context: deal, policies, email_history, feedback
  - Generate 150-200 word professional emails
  - Reference specific policy violations
  - Provide justification for counter-offers
  - Include clear call-to-action
  - Maintain consistent voice across rounds
  - _Requirements: 5, 15_

- [ ] 16.3 Implement generate_outbound_email method
  - Accept context: company_name, research, contact, user_profile
  - Generate personalized cold outreach emails
  - Reference specific company activities
  - Include tailored content ideas
  - _Requirements: 32, 36_


- [ ] 17. Implement CriticAgent and ReviewLoop
  - Create CriticAgent class
  - Implement evaluate_draft method
  - Create ReviewLoop class
  - Implement ReviewLoop execution logic
  - _Requirements: 16_

- [ ] 17.1 Create CriticAgent class
  - Create `agents/critic.py`
  - Implement LlmAgent with Gemini 2.0 Flash
  - Set temperature to 0.1 for strict validation
  - Define system instruction for policy compliance checking
  - _Requirements: 16_

- [ ] 17.2 Implement evaluate_draft method
  - Check minimum rate requirements
  - Verify usage rights limits
  - Ensure no red flag terms accepted
  - Validate deliverable scope
  - Return approval status and specific feedback
  - _Requirements: 16_

- [ ] 17.3 Create ReviewLoop class
  - Create `agents/review_loop.py`
  - Implement LoopAgent pattern
  - Set max_iterations to 3
  - Orchestrate DraftingAgent and CriticAgent
  - _Requirements: 16_

- [ ] 17.4 Implement ReviewLoop execution logic
  - Execute writer-critic pattern
  - Iterate until approval or max iterations
  - Provide feedback for each iteration
  - Escalate to user if no convergence
  - _Requirements: 16_

- [ ] 18. Implement SendAgent (CustomAgent)
  - Create SendAgent class
  - Implement send_gmail_reply tool
  - Add retry logic and audit logging
  - _Requirements: 17, 23, 27_

- [ ] 18.1 Create SendAgent class
  - Create `agents/send.py`
  - Implement CustomAgent pattern
  - _Requirements: 17_

- [ ] 18.2 Implement send_gmail_reply tool
  - Create `@tool` decorated function
  - Retrieve thread to extract subject and recipient
  - Create MIME message with proper headers
  - Preserve email threading (In-Reply-To, References)
  - Send via Gmail API
  - _Requirements: 17, 27_

- [ ] 18.3 Add retry logic and audit logging
  - Implement 3 retries with exponential backoff
  - Log all sent emails to Firestore audit_logs
  - Include timestamp, recipient, subject, message_id
  - _Requirements: 17, 23_

- [ ] 19. Implement NegotiationAgent (SequentialAgent)
  - Create NegotiationAgent class
  - Implement execute_negotiation method
  - Add state management and escalation
  - _Requirements: 5, 13, 19_

- [ ] 19.1 Create NegotiationAgent class
  - Create `agents/negotiation.py`
  - Implement SequentialAgent pattern
  - Orchestrate: PolicyAgent → DraftingAgent → ReviewLoop → SendAgent
  - _Requirements: 13_

- [ ] 19.2 Implement execute_negotiation method
  - Check negotiation round limit (max 5)
  - Build context for sub-agents
  - Execute agents in sequence
  - Update deal state in Firestore
  - Emit WebSocket events for status updates
  - _Requirements: 5, 13_

- [ ] 19.3 Add state management and escalation
  - Track negotiation rounds
  - Store email history
  - Handle escalation to user
  - Implement termination conditions
  - _Requirements: 5, 13, 19_


---

## Phase 5: Advanced Agents (Contract, Research, Prospecting)

- [ ] 20. Implement ContractCriticAgent (LlmAgent)
  - Create ContractCriticAgent class
  - Implement analyze_contract method
  - Add PDF handling and error recovery
  - _Requirements: 6, 18_

- [ ] 20.1 Create ContractCriticAgent class
  - Create `agents/contract_critic.py`
  - Implement LlmAgent with Gemini 2.0 Flash
  - Set temperature to 0.1 for consistent analysis
  - Define system instruction for contract analysis
  - _Requirements: 18_

- [ ] 20.2 Implement analyze_contract method
  - Accept PDF file URL or bytes
  - Pass PDF directly to Gemini (native PDF support)
  - Scan for red flag terms: perpetuity, exclusive, net 60/90, work for hire
  - Identify missing clauses: kill fee, content approval, revision limits
  - Assign severity levels (high, medium, low)
  - Generate counter-language suggestions
  - Return structured JSON
  - _Requirements: 6, 18_

- [ ] 20.3 Add PDF handling and error recovery
  - Download PDFs from Cloud Storage
  - Handle large PDFs (chunking if needed)
  - Timeout after 15 seconds
  - Return partial results on errors
  - _Requirements: 18_

- [ ] 21. Implement ResearchAgent (ParallelAgent)
  - Create ResearchAgent class
  - Create CompanySearchAgent sub-agent
  - Create NewsSearchAgent sub-agent
  - Create WebScraperAgent sub-agent
  - Implement parallel execution logic
  - Add caching for research results
  - _Requirements: 1, 35_

- [ ] 21.1 Create ResearchAgent class
  - Create `agents/research.py`
  - Implement ParallelAgent pattern
  - Set timeout to 15 seconds
  - _Requirements: 35_

- [ ] 21.2 Create CompanySearchAgent sub-agent
  - Create `agents/research/company_search.py`
  - Implement CustomAgent with SerpAPI integration
  - Search for company website, LinkedIn, description
  - Return structured company info
  - _Requirements: 1, 35_

- [ ] 21.3 Create NewsSearchAgent sub-agent
  - Create `agents/research/news_search.py`
  - Implement CustomAgent with SerpAPI news search
  - Find recent news articles (last 30 days)
  - Return top 5 news items with titles, dates, sources
  - _Requirements: 1, 35_

- [ ] 21.4 Create WebScraperAgent sub-agent
  - Create `agents/research/web_scraper.py`
  - Implement CustomAgent with Firecrawl integration
  - Scrape company website for content
  - Extract markdown content (first 1000 chars)
  - _Requirements: 1, 35_

- [ ] 21.5 Implement parallel execution logic
  - Execute all sub-agents concurrently
  - Use asyncio.gather with timeout
  - Handle partial failures gracefully
  - Synthesize findings into intelligence brief using Gemini
  - _Requirements: 1, 35_

- [ ] 21.6 Add caching for research results
  - Cache results in Firestore for 7 days
  - Use key: `research:{company_name}:{hash}`
  - Reduce API costs and improve latency
  - _Requirements: 35_


- [ ] 22. Implement ProspectingAgent (SequentialAgent)
  - Create ProspectingAgent class
  - Create EmailFinderAgent sub-agent
  - Implement prospect_company method
  - Add error handling for missing contacts
  - _Requirements: 32, 33, 36_

- [ ] 22.1 Create ProspectingAgent class
  - Create `agents/prospecting.py`
  - Implement SequentialAgent pattern
  - Orchestrate: ResearchAgent → EmailFinderAgent → DraftingAgent
  - _Requirements: 32_

- [ ] 22.2 Create EmailFinderAgent sub-agent
  - Create `agents/prospecting/email_finder.py`
  - Implement CustomAgent with Hunter.io integration
  - Search for contacts with relevant titles (Brand Partnerships, Influencer Marketing, Marketing Manager)
  - Rank contacts by relevance
  - Return email, name, title, confidence score
  - _Requirements: 36_

- [ ] 22.3 Implement prospect_company method
  - Execute research on target company
  - Find contact email
  - Generate personalized outreach email
  - Store draft in Firestore
  - Update wishlist status
  - Emit WebSocket event
  - _Requirements: 32, 33_

- [ ] 22.4 Add error handling for missing contacts
  - Flag companies for manual research if no contact found
  - Return partial results with research data
  - _Requirements: 32, 36_

---

## Phase 6: Voice Assistant (KAI Agent)

- [ ] 23. Implement KAI Agent (LlmAgent)
  - Create KAI Agent class
  - Define KAI tools for data access
  - Implement handle_voice_query method
  - Add context awareness and follow-up handling
  - _Requirements: 41, 42_

- [ ] 23.1 Create KAI Agent class
  - Create `agents/kai.py`
  - Implement LlmAgent with Gemini 2.0 Flash
  - Set temperature to 0.3 for natural conversation
  - Define conversational system instruction
  - _Requirements: 41, 42_

- [ ] 23.2 Define KAI tools for data access
  - Create `query_deals` tool with flexible filters
  - Create `get_analytics` tool for metrics calculation
  - Create `get_deal_details` tool for specific deal info
  - Create `analyze_contract` tool for red flag summary
  - Create `get_upcoming_deadlines` tool
  - Create `compare_deals` tool
  - Create `get_negotiation_history` tool
  - Create `search_knowledge_base` tool
  - _Requirements: 41, 42_

- [ ] 23.3 Implement handle_voice_query method
  - Accept text query from speech-to-text
  - Use Gemini function calling to determine tool
  - Execute tool and fetch data
  - Generate natural language response (2-3 sentences)
  - Maintain conversation context
  - _Requirements: 41, 42_

- [ ] 23.4 Add context awareness and follow-up handling
  - Store conversation history in session
  - Handle ambiguous queries with clarifying questions
  - Provide proactive suggestions
  - _Requirements: 41, 42_

- [ ] 24. Implement Google Cloud Text-to-Speech Integration
  - Set up Cloud TTS client
  - Implement kai_speak function
  - Create API endpoint for TTS
  - Add caching for common phrases
  - _Requirements: 41_

- [ ] 24.1 Set up Cloud TTS client
  - Create `tools/tts_tools.py`
  - Initialize TextToSpeechClient
  - Configure Chirp 3 HD voice (en-US-Chirp3-HD-F)
  - _Requirements: 41_

- [ ] 24.2 Implement kai_speak function
  - Accept text response from KAI
  - Configure audio output (MP3, speaking rate, pitch)
  - Generate speech using Cloud TTS API
  - Return audio bytes
  - _Requirements: 41_

- [ ] 24.3 Create API endpoint for TTS
  - POST `/api/kai/speak` endpoint
  - Accept text input
  - Return audio stream
  - Set proper content-type headers
  - _Requirements: 41_

- [ ] 24.4 Add caching for common phrases
  - Cache frequently used responses
  - Use LRU cache with 100 max size
  - Reduce API costs
  - _Requirements: 41_


---

## Phase 7: Frontend (Landing Page & Dashboard)

- [ ] 25. Initialize Next.js 14 Project
  - Create Next.js project with App Router
  - Configure Tailwind CSS with design tokens
  - Install dependencies
  - _Requirements: 20, 37, 40, 43_

- [ ] 25.1 Create Next.js project with App Router
  - Run `npx create-next-app@latest patron-ui`
  - Select TypeScript, Tailwind CSS, App Router
  - Create directory structure: `app/`, `components/`, `lib/`, `styles/`
  - _Requirements: 43_

- [ ] 25.2 Configure Tailwind CSS with design tokens
  - Create `tailwind.config.js` with Patron color palette
  - Define spacing scale, typography, animations
  - Import design tokens from UX/UI design system
  - _Requirements: 43_

- [ ] 25.3 Install dependencies
  - Install Framer Motion for animations
  - Install Radix UI and shadcn/ui for components
  - Install Socket.io client for WebSocket
  - Install Recharts for data visualization
  - Install Zustand for state management
  - _Requirements: 20, 37, 40_

- [ ] 26. Build Landing Page
  - Create landing page layout
  - Build Hero section
  - Build Feature Showcase section
  - Build Demo vs Live Mode comparison
  - Build Social Proof section
  - Build Final CTA section
  - Optimize landing page performance
  - _Requirements: 39, 43_

- [ ] 26.1 Create landing page layout
  - Create `app/(landing)/page.tsx`
  - Implement sticky navigation bar
  - Add floating action button for mobile
  - _Requirements: 43_

- [ ] 26.2 Build Hero section
  - Create `components/landing/Hero.tsx`
  - Implement headline with gradient text effect
  - Add dual CTAs: "Try Demo" (primary) and "Sign Up with Gmail" (secondary)
  - Add animated dashboard preview
  - Implement scroll-triggered animations
  - _Requirements: 43_

- [ ] 26.3 Build Feature Showcase section
  - Create `components/landing/FeatureShowcase.tsx`
  - Implement tabbed interface for 5 features
  - Add animated demos for each feature
  - Features: Auto-Negotiate, Contract Analysis, Company Research, Outbound Prospecting, Voice Assistant
  - _Requirements: 43_

- [ ] 26.4 Build Demo vs Live Mode comparison
  - Create `components/landing/DemoVsLive.tsx`
  - Implement side-by-side comparison cards
  - Add comparison table
  - Include judge-specific callout
  - _Requirements: 39, 43_

- [ ] 26.5 Build Social Proof section
  - Create `components/landing/SocialProof.tsx`
  - Add trust bar with brand logos
  - Implement testimonial cards (3 fictional testimonials)
  - Add metrics showcase (4 key metrics)
  - _Requirements: 43_

- [ ] 26.6 Build Final CTA section
  - Create `components/landing/FinalCTA.tsx`
  - Implement gradient background
  - Add dual CTAs with prominent styling
  - _Requirements: 43_

- [ ] 26.7 Optimize landing page performance
  - Implement lazy loading for below-fold content
  - Optimize images with Next.js Image component
  - Add SEO metadata and structured data
  - Ensure < 2 second load time
  - _Requirements: 43_


- [ ] 27. Build Mission Control Dashboard
  - Create dashboard layout
  - Build dashboard home page
  - Create Deal Card component
  - Build Deal Detail page
  - Create Negotiation Timeline component
  - Build Policy Editor page
  - Build Outbound Queue page
  - Build Dream Companies page
  - _Requirements: 4, 5, 7, 20, 21, 31, 33_

- [ ] 27.1 Create dashboard layout
  - Create `app/dashboard/layout.tsx`
  - Implement sidebar navigation (240px fixed width)
  - Add header with search, notifications, profile
  - Make responsive for mobile/tablet
  - _Requirements: 20_

- [ ] 27.2 Build dashboard home page
  - Create `app/dashboard/page.tsx`
  - Add quick stats (4 metric cards)
  - Display active deals in card grid (3 columns desktop, 2 tablet, 1 mobile)
  - Add live agent activity feed
  - _Requirements: 20_

- [ ] 27.3 Create Deal Card component
  - Create `components/dashboard/DealCard.tsx`
  - Display brand name, status badge, offer amount, last activity
  - Add hover effects and animations
  - Implement click to navigate to detail view
  - _Requirements: 20_

- [ ] 27.4 Build Deal Detail page
  - Create `app/dashboard/deals/[id]/page.tsx`
  - Display deal header with brand, status, amount
  - Show intelligence brief
  - Implement negotiation timeline component
  - Display contract analysis if available
  - Add action buttons (Engage, Accept Terms, Request Revisions)
  - _Requirements: 7, 20_

- [ ] 27.5 Create Negotiation Timeline component
  - Create `components/dashboard/NegotiationTimeline.tsx`
  - Implement vertical timeline with rounds
  - Show agent actions and messages
  - Add timestamps and status indicators
  - _Requirements: 5, 20_

- [ ] 27.6 Build Policy Editor page
  - Create `app/dashboard/policies/page.tsx`
  - Add form fields: min_rate, deliverables, max_usage_rights_months, red_flag_terms
  - Implement validation
  - Add save button with success confirmation
  - _Requirements: 4, 21_

- [ ] 27.7 Build Outbound Queue page
  - Create `app/dashboard/outbound/page.tsx`
  - Display drafted prospecting emails
  - Show company name, contact email, personalization hooks
  - Add "Edit Draft" and "Approve & Send" buttons
  - _Requirements: 33_

- [ ] 27.8 Build Dream Companies page
  - Create `app/dashboard/wishlist/page.tsx`
  - Display wishlist companies with status
  - Add "Add Company" form
  - Show priority levels
  - _Requirements: 31_

- [ ] 28. Implement WebSocket Integration
  - Create WebSocket client
  - Create WebSocket context provider
  - Implement real-time deal updates
  - Implement live agent activity feed
  - _Requirements: 37_

- [ ] 28.1 Create WebSocket client
  - Create `lib/socket.ts` with Socket.io client
  - Implement connection with authentication
  - Add automatic reconnection logic
  - _Requirements: 37_

- [ ] 28.2 Create WebSocket context provider
  - Create `components/providers/SocketProvider.tsx`
  - Provide socket instance to all components
  - Handle connection status
  - _Requirements: 37_

- [ ] 28.3 Implement real-time deal updates
  - Listen for `deal_updated` events
  - Update deal cards in real-time
  - Show toast notifications for important events
  - _Requirements: 37_

- [ ] 28.4 Implement live agent activity feed
  - Listen for `agent_status` events
  - Display agent name, action, timestamp
  - Add pulse animation for active agents
  - _Requirements: 37_


- [ ] 29. Build Analytics Dashboard
  - Create analytics page
  - Implement metric cards
  - Add data visualization charts
  - Implement outreach metrics section
  - _Requirements: 33, 40_

- [ ] 29.1 Create analytics page
  - Create `app/dashboard/analytics/page.tsx`
  - Add date range filter (7d, 30d, 90d, all time)
  - _Requirements: 40_

- [ ] 29.2 Implement metric cards
  - Create `components/analytics/MetricCard.tsx`
  - Display: Total Deals, Avg Deal Value, Success Rate, Avg Rounds
  - Show trend indicators (up/down arrows)
  - _Requirements: 40_

- [ ] 29.3 Add data visualization charts
  - Create deal value over time line chart
  - Create deal status breakdown donut chart
  - Create top brands bar chart
  - Use Recharts library
  - _Requirements: 40_

- [ ] 29.4 Implement outreach metrics section
  - Display emails sent, reply rate, conversion rate
  - Show prospecting performance
  - _Requirements: 33, 40_

- [ ] 30. Implement Voice UI (KAI Interface)
  - Create KAI voice interface component
  - Integrate Web Speech API for STT
  - Implement KAI query flow
  - Integrate TTS playback
  - Add voice level meter
  - _Requirements: 41_

- [ ] 30.1 Create KAI voice interface component
  - Create `components/dashboard/KAIInterface.tsx`
  - Add "Talk to KAI" button with microphone icon
  - Implement KAI orb with animations (idle, listening, processing, speaking)
  - _Requirements: 41_

- [ ] 30.2 Integrate Web Speech API for STT
  - Use browser's SpeechRecognition API
  - Capture user voice input
  - Convert speech to text
  - Handle errors and timeouts
  - _Requirements: 41_

- [ ] 30.3 Implement KAI query flow
  - Send text query to `/api/kai/query` endpoint
  - Display transcript (user query + KAI response)
  - Show visual indicators for listening/processing/speaking states
  - _Requirements: 41_

- [ ] 30.4 Integrate TTS playback
  - Fetch audio from `/api/kai/speak` endpoint
  - Play audio through browser
  - Show waveform animation during playback
  - _Requirements: 41_

- [ ] 30.5 Add voice level meter
  - Display microphone input level
  - Visual feedback during recording
  - _Requirements: 41_

- [ ] 31. Build User Profile Page
  - Create profile page
  - Implement profile completion indicator
  - _Requirements: 38_

- [ ] 31.1 Create profile page
  - Create `app/dashboard/profile/page.tsx`
  - Add form fields: creator_name, niche, follower_count, engagement_rate, social_links
  - Allow portfolio uploads (up to 5 items)
  - Add bio text area (max 500 chars)
  - _Requirements: 38_

- [ ] 31.2 Implement profile completion indicator
  - Calculate completion percentage
  - Show progress bar
  - Prompt for missing fields
  - _Requirements: 38_


---

## Phase 8: Demo Mode & Testing

- [ ] 32. Implement Demo Mode
  - Create demo data generator
  - Implement demo mode toggle
  - Mock agent processing in demo mode
  - Implement demo reset functionality
  - _Requirements: 39_

- [ ] 32.1 Create demo data generator
  - Create `lib/demo_data.ts`
  - Generate 5 realistic deal scenarios
  - Include: low-ball offer, fair offer, contract with red flags, outbound reply, multi-round negotiation
  - _Requirements: 39_

- [ ] 32.2 Implement demo mode toggle
  - Add demo mode setting in user preferences
  - Create `/demo` route that enables demo mode
  - Display "DEMO MODE" banner when active
  - _Requirements: 39_

- [ ] 32.3 Mock agent processing in demo mode
  - Simulate agent execution with delays
  - Generate realistic responses
  - Update deal states as if real agents processed
  - _Requirements: 39_

- [ ] 32.4 Implement demo reset functionality
  - Add "Reset Demo" button
  - Restore initial demo data
  - Clear all demo modifications
  - _Requirements: 39_

- [ ] 33. Write Core Functionality Tests
  - Set up testing framework
  - Write API endpoint tests
  - Write agent integration tests
  - _Requirements: 29_

- [ ] 33.1 Set up testing framework
  - Install pytest for backend tests
  - Install Jest and React Testing Library for frontend
  - Configure test environments
  - _Requirements: 29_

- [ ] 33.2 Write API endpoint tests
  - Test all CRUD endpoints
  - Test authentication and authorization
  - Test error handling
  - _Requirements: 29_

- [ ] 33.3 Write agent integration tests
  - Test CoordinatorAgent delegation
  - Test NegotiationAgent workflow
  - Test ResearchAgent parallel execution
  - _Requirements: 29_

- [ ]* 33.4 Write unit tests for agents
  - Test IngestionAgent email parsing
  - Test TriageAgent classification
  - Test DraftingAgent email generation
  - Test CriticAgent validation
  - Test ContractCriticAgent PDF analysis
  - _Requirements: 29_

- [ ]* 33.5 Write frontend component tests
  - Test DealCard rendering
  - Test Policy Editor validation
  - Test WebSocket connection
  - Test KAI interface
  - _Requirements: 29_

- [ ]* 33.6 Write end-to-end tests
  - Test complete deal flow (email → triage → negotiation → acceptance)
  - Test outbound prospecting flow
  - Test voice query flow
  - _Requirements: 29_


---

## Phase 9: Worker Service & Pub/Sub Integration

- [ ] 34. Create Worker Service
  - Initialize worker project structure
  - Set up FastAPI worker application
  - Implement Pub/Sub message handlers
  - Implement message processing logic
  - Add error handling and retry logic
  - _Requirements: 9, 24, 25, 29_

- [ ] 34.1 Initialize worker project structure
  - Create `patron-worker/` directory
  - Create subdirectories: `worker/`, `agents/`, `tools/`, `config/`
  - Create `requirements.txt` with dependencies
  - Create `Dockerfile`
  - _Requirements: 9, 25_

- [ ] 34.2 Set up FastAPI worker application
  - Create `worker/main.py` with FastAPI app
  - Add health check endpoint
  - Configure structured logging
  - _Requirements: 9, 25_

- [ ] 34.3 Implement Pub/Sub message handlers
  - Create `/worker/negotiate` endpoint for negotiate-task-sub
  - Create `/worker/analyze` endpoint for analyze-contract-sub
  - Create `/worker/research` endpoint for research-company-sub
  - Create `/worker/prospect` endpoint for prospect-company-sub
  - _Requirements: 9, 24_

- [ ] 34.4 Implement message processing logic
  - Decode Pub/Sub message data
  - Extract deal_id, user_id, and other parameters
  - Invoke appropriate agent
  - Update Firestore with results
  - Emit WebSocket events via API
  - Acknowledge message on success
  - Nack message on failure for retry
  - _Requirements: 9, 24_

- [ ] 34.5 Add error handling and retry logic
  - Implement try-catch for all agent executions
  - Log errors to Cloud Logging
  - Return 500 for retryable errors
  - Return 200 for non-retryable errors
  - _Requirements: 29_

- [ ] 35. Integrate Agents with Worker
  - Copy agent implementations to worker
  - Configure agent initialization
  - Implement WebSocket event emission from worker
  - _Requirements: 9, 22, 37_

- [ ] 35.1 Copy agent implementations to worker
  - Copy all agent files from patron-api to patron-worker
  - Ensure NegotiationAgent, ContractCriticAgent, ResearchAgent, ProspectingAgent are available
  - _Requirements: 9_

- [ ] 35.2 Configure agent initialization
  - Initialize all agents on worker startup
  - Load API keys from Secret Manager
  - Set up Firestore client
  - _Requirements: 9, 22_

- [ ] 35.3 Implement WebSocket event emission from worker
  - Create HTTP client to call patron-api WebSocket emit endpoint
  - Send agent status updates
  - Send deal updates
  - _Requirements: 37_


---

## Phase 10: Deployment & Production

- [ ] 36. Prepare Docker Images
  - Create Dockerfile for patron-api
  - Create Dockerfile for patron-worker
  - Create Dockerfile for patron-ui
  - Optimize Docker images
  - _Requirements: 25_

- [ ] 36.1 Create Dockerfile for patron-api
  - Use `python:3.11-slim` base image
  - Copy requirements and install dependencies
  - Copy application code
  - Expose port 8080
  - Add health check
  - Set CMD to run FastAPI with uvicorn
  - _Requirements: 25_

- [ ] 36.2 Create Dockerfile for patron-worker
  - Similar to patron-api Dockerfile
  - Configure for long-running tasks (5-minute timeout)
  - _Requirements: 25_

- [ ] 36.3 Create Dockerfile for patron-ui
  - Use `node:18-alpine` base image
  - Copy package.json and install dependencies
  - Copy application code
  - Build Next.js application
  - Expose port 3000
  - Set CMD to run Next.js production server
  - _Requirements: 25_

- [ ] 36.4 Optimize Docker images
  - Use multi-stage builds
  - Minimize layer count
  - Remove unnecessary files
  - Target < 500MB per image
  - _Requirements: 25_

- [ ] 37. Deploy to Cloud Run
  - Build and push Docker images
  - Deploy patron-api service
  - Deploy patron-worker service
  - Deploy patron-ui service
  - Configure Pub/Sub push endpoints
  - _Requirements: 9, 24, 25_

- [ ] 37.1 Build and push Docker images
  - Build patron-api: `gcloud builds submit --tag gcr.io/patron-477615/patron-api`
  - Build patron-worker: `gcloud builds submit --tag gcr.io/patron-477615/patron-worker`
  - Build patron-ui: `gcloud builds submit --tag gcr.io/patron-477615/patron-ui`
  - _Requirements: 25_

- [ ] 37.2 Deploy patron-api service
  - Deploy with: min-instances=0, max-instances=10, memory=512Mi, cpu=1, timeout=60s, concurrency=80
  - Set environment variables: GOOGLE_CLOUD_PROJECT, ENVIRONMENT
  - Set secrets: GMAIL_CLIENT_SECRET, JWT_SECRET
  - Allow unauthenticated access
  - _Requirements: 25_

- [ ] 37.3 Deploy patron-worker service
  - Deploy with: min-instances=0, max-instances=5, memory=1Gi, cpu=2, timeout=300s, concurrency=1
  - Set environment variables: GOOGLE_CLOUD_PROJECT, ENVIRONMENT
  - Set secrets: SERPAPI_KEY, HUNTER_IO_KEY, FIRECRAWL_KEY
  - No unauthenticated access (internal only)
  - _Requirements: 9, 25_

- [ ] 37.4 Deploy patron-ui service
  - Deploy with: min-instances=0, max-instances=5, memory=512Mi, cpu=1, timeout=60s
  - Set environment variable: NEXT_PUBLIC_API_URL
  - Allow unauthenticated access
  - _Requirements: 25_

- [ ] 37.5 Configure Pub/Sub push endpoints
  - Get patron-worker service URL
  - Update all subscriptions with worker URL + endpoint path
  - Grant Pub/Sub service account invoker role on patron-worker
  - _Requirements: 24_


- [ ] 38. Set Up Monitoring & Logging
  - Configure Cloud Logging
  - Create monitoring dashboard
  - Set up alerting
  - _Requirements: 30_

- [ ] 38.1 Configure Cloud Logging
  - Verify structured logging in all services
  - Set log retention to 30 days
  - Create log-based metrics for errors
  - _Requirements: 30_

- [ ] 38.2 Create monitoring dashboard
  - Create dashboard in Cloud Monitoring
  - Add charts for: request count, latency (p50, p95, p99), error rate, instance count
  - Add charts for Pub/Sub message age and backlog
  - _Requirements: 30_

- [ ] 38.3 Set up alerting
  - Create alert for error rate > 5%
  - Create alert for latency p95 > 5 seconds
  - Create alert for Pub/Sub message age > 5 minutes
  - Configure email notifications
  - _Requirements: 30_

- [ ]* 38.4 Enable Cloud Profiler
  - Add Cloud Profiler to patron-api and patron-worker
  - Profile CPU and memory usage
  - _Requirements: 30_

- [ ] 39. Set Up CI/CD Pipeline
  - Create Cloud Build configuration
  - Set up GitHub Actions (optional alternative)
  - Implement blue-green deployment
  - _Requirements: 25_

- [ ] 39.1 Create Cloud Build configuration
  - Create `cloudbuild.yaml` for each service
  - Add steps: run tests, build Docker image, push to registry, deploy to Cloud Run
  - _Requirements: 25_

- [ ] 39.2 Set up GitHub Actions (optional alternative)
  - Create `.github/workflows/deploy.yml`
  - Trigger on push to main branch
  - Authenticate with GCP service account
  - Build and deploy services
  - _Requirements: 25_

- [ ] 39.3 Implement blue-green deployment
  - Deploy new revisions with --no-traffic flag
  - Gradually shift traffic (10% → 50% → 100%)
  - Monitor metrics during rollout
  - _Requirements: 25_

- [ ] 40. Final Production Checklist
  - Verify all services are running
  - Test end-to-end flows
  - Verify WebSocket real-time updates
  - Test Gmail integration
  - Load test the system
  - Security audit
  - Cost optimization review
  - Documentation
  - _Requirements: All_

- [ ] 40.1 Verify all services are running
  - Check patron-api health endpoint
  - Check patron-worker health endpoint
  - Check patron-ui loads correctly
  - _Requirements: 25_

- [ ] 40.2 Test end-to-end flows
  - Test OAuth login flow
  - Test email ingestion and triage
  - Test negotiation workflow
  - Test contract analysis
  - Test company research
  - Test outbound prospecting
  - Test voice assistant (KAI)
  - Test analytics dashboard
  - Test demo mode
  - _Requirements: All_

- [ ] 40.3 Verify WebSocket real-time updates
  - Connect to WebSocket
  - Trigger agent action
  - Verify real-time status updates in UI
  - _Requirements: 37_

- [ ] 40.4 Test Gmail integration
  - Send test email to monitored label
  - Verify ingestion and triage
  - Verify email sending works
  - _Requirements: 27_

- [ ] 40.5 Load test the system
  - Use Apache Bench or Locust
  - Test with 100 concurrent users
  - Verify autoscaling works
  - Check for errors under load
  - _Requirements: 25_

- [ ] 40.6 Security audit
  - Verify IAM permissions are minimal
  - Check Firestore security rules
  - Verify secrets are not exposed
  - Test authentication and authorization
  - _Requirements: 22_

- [ ] 40.7 Cost optimization review
  - Set min-instances to 0 for non-critical services
  - Enable CPU throttling
  - Verify caching is working
  - Set budget alerts
  - _Requirements: 25_

- [ ] 40.8 Documentation
  - Document API endpoints
  - Document agent workflows
  - Document deployment process
  - Create user guide
  - _Requirements: All_

---

## Summary

This comprehensive task list covers all 43 requirements across 10 major phases:

1. **Phase 1**: GCP Infrastructure (6 tasks, 18 sub-tasks)
2. **Phase 2**: Core Backend API (4 tasks, 13 sub-tasks)
3. **Phase 3**: Agent Framework & Core Agents (3 tasks, 11 sub-tasks)
4. **Phase 4**: Negotiation System (5 tasks, 15 sub-tasks)
5. **Phase 5**: Advanced Agents (3 tasks, 12 sub-tasks)
6. **Phase 6**: Voice Assistant (2 tasks, 8 sub-tasks)
7. **Phase 7**: Frontend (7 tasks, 26 sub-tasks)
8. **Phase 8**: Demo Mode & Testing (2 tasks, 6 sub-tasks)
9. **Phase 9**: Worker Service (2 tasks, 8 sub-tasks)
10. **Phase 10**: Deployment & Production (4 tasks, 23 sub-tasks)

**Total**: 38 major tasks, 140+ sub-tasks

**Estimated Timeline**: 8-12 weeks with 3-5 developers

**Key Success Factors**:
- Follow the task order for proper dependency management
- Test each component before integration
- Use demo mode for rapid iteration
- Monitor costs and performance throughout
- Maintain comprehensive logging for debugging

**Optional Tasks** (marked with *):
- Extensive unit tests (can be added later)
- Cloud Profiler integration (nice-to-have)
- Some advanced monitoring features

This task list ensures EVERYTHING is covered - from infrastructure to deployment, with no gaps. Each task is specific, actionable, and references the requirements it addresses.

