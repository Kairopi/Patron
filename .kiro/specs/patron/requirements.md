# Requirements Document

## Introduction

Patron is an autonomous multi-agent system designed to automate the brand sponsorship lifecycle for creators and agencies in the creator economy. The system addresses the "manual mayhem" problem where creators and agencies spend excessive time on administrative tasks like negotiating deals, analyzing contracts, and managing sponsorship workflows. Patron functions as an autonomous business manager that handles sponsorship deals from initial email ingestion through contract analysis and lifecycle management.

The system is built using Google Agent Development Kit (ADK) and deployed on Google Cloud Run with an event-driven, serverless architecture. It leverages Gemini AI models for reasoning and decision-making, and uses Google Cloud services including Firestore, Pub/Sub, and Gmail API.

**Hackathon Optimization Note:** This requirements document is optimized for rapid hackathon development with maximum demo impact. Key optimizations include: using Gemini's native PDF support for contract analysis (no OCR needed), implementing deadline tracking in the dashboard UI (no Calendar API integration), using Cloud Run's built-in logging (no custom monitoring dashboards), and implementing simple 3-step OAuth flow (redirect → callback → store tokens) using Google's official libraries for rapid Gmail integration. 

**Winning Features:** Patron includes cutting-edge features designed to wow judges: real-time WebSocket updates showing live agent activity, KAI voice assistant for hands-free deal management using Google Cloud Text-to-Speech (Chirp 3 HD voices), comprehensive analytics dashboard, user profile/portfolio management for personalized outreach, and demo/sandbox mode for seamless presentations. These features demonstrate advanced ADK patterns, Cloud Run capabilities, and innovative user experience design.

**Agent Architecture:** The system implements 13 specialized AI agents working in concert: CoordinatorAgent (orchestrator), IngestionAgent, TriageAgent, NegotiationAgent (with sub-agents: PolicyAgent, DraftingAgent, CriticAgent, SendAgent), ContractCriticAgent, ResearchAgent (ParallelAgent), ProspectingAgent, and KAI Agent. This multi-agent architecture demonstrates sophisticated ADK patterns including SequentialAgent, ParallelAgent, LoopAgent, and CustomAgent implementations.

## Glossary

- **Patron System**: The complete autonomous multi-agent platform that manages brand sponsorship workflows
- **Mission Control UI**: The web-based dashboard where users monitor agent activities and make approval decisions
- **Deal**: A single brand sponsorship opportunity tracked through its complete lifecycle
- **Agent Team**: The collection of specialized AI agents that perform specific tasks within the system
- **User Policy**: Pre-defined rules stored in Firestore that guide agent negotiation behavior
- **Red Flag**: A potentially unfavorable contract term identified by automated analysis
- **Gmail Integration**: The connection to user's Gmail account for reading and sending sponsorship emails
- **Firestore Database**: The persistent storage system for user policies, deal states, and agent memory
- **Google ADK**: Google Agent Development Kit, an open-source framework for building, testing, and deploying stateful multi-agent systems
- **Cloud Run Service**: A stateless, HTTP-based Cloud Run resource that responds to requests and autoscales
- **Cloud Run Worker Pool**: A Cloud Run resource type for non-request-based pull workloads like Pub/Sub consumers
- **Pub/Sub**: Google Cloud Pub/Sub messaging service used for event-driven communication between services
- **LlmAgent**: An ADK agent class that uses LLM reasoning for decision-making tasks
- **SequentialAgent**: An ADK workflow agent that executes sub-agents in a deterministic sequence
- **LoopAgent**: An ADK agent that repeatedly executes sub-agents until a condition is met
- **ParallelAgent**: An ADK workflow agent that executes multiple sub-agents concurrently for improved performance
- **CustomAgent**: An ADK agent class for tool-based agents that execute specific functions
- **Gemini Model**: Google's foundation AI model used for reasoning, function calling, and text generation
- **Session State**: ADK's ephemeral memory mechanism for tracking conversation context within an active session
- **Service Account**: Google Cloud identity used for secure API access with minimal required permissions
- **ResearchAgent**: An ADK ParallelAgent that gathers intelligence on companies using web search and browsing tools
- **ProspectingAgent**: An ADK SequentialAgent that handles outbound outreach to wishlist companies
- **Dream Company Wishlist**: A user-curated list of target brands for proactive outreach
- **Outbound Queue**: The section of Mission Control UI showing drafted prospecting emails awaiting approval
- **Intelligence Brief**: A synthesized summary of research findings about a company and deal recommendations
- **Email Finding Tool**: A custom ADK tool that discovers contact emails at target companies using third-party APIs
- **Browser Tool**: A custom ADK tool that extracts content from web pages for research purposes
- **Personalization Hook**: A specific, recent company activity used to make outreach emails relevant and timely
- **Cold Outreach**: Proactive emails sent to wishlist companies to initiate sponsorship conversations
- **WebSocket**: A communication protocol that provides full-duplex communication channels over a single TCP connection for real-time updates
- **Socket.io**: A JavaScript library for real-time web applications that enables bidirectional communication between clients and servers
- **User Profile**: Creator's portfolio information including niche, follower count, social links, and content examples
- **Demo Mode**: A sandbox environment with mock data for demonstrating the system without real Gmail integration
- **Analytics Dashboard**: A visual interface displaying deal metrics, success rates, and performance statistics
- **KAI**: The voice-activated AI assistant agent that helps creators manage deals through natural language voice commands
- **Web Speech API**: Browser-native API for speech recognition (speech-to-text) and speech synthesis (text-to-speech)
- **Google Cloud Text-to-Speech API**: Google's text-to-speech service using Chirp 3 HD voices for natural-sounding conversational AI audio
- **Voice Command**: Natural language spoken input that KAI interprets to perform actions or retrieve information

## Requirements

### Requirement 1: Intelligent Deal Enrichment with Research

**User Story:** As a creator, I want the system to automatically research incoming brand offers and provide intelligence on the company and typical deal values, so that I can negotiate from a position of knowledge.

#### Acceptance Criteria

1. WHEN a new sponsorship email is detected, THE Patron System SHALL extract the brand name and sender information
2. WHEN brand information is extracted, THE CoordinatorAgent SHALL delegate research tasks to a ResearchAgent
3. THE Patron System SHALL implement a ResearchAgent using the ADK ParallelAgent class to execute multiple research tasks simultaneously
4. THE ResearchAgent SHALL use the google_search tool to find the company's official website, LinkedIn page, and recent news articles
5. THE ResearchAgent SHALL use a custom browser tool to scrape the company's About Us page, recent blog posts, and press releases
6. THE ResearchAgent SHALL use the google_search tool with queries like "[Brand Name] influencer sponsorship rates" to find public deal data
7. THE ResearchAgent SHALL search for the sender's LinkedIn profile to identify their role and background
8. WHEN research is complete, THE CoordinatorAgent SHALL use Gemini Model to synthesize findings into a 2-3 sentence intelligence brief
9. THE intelligence brief SHALL include: company background, typical sponsorship budget range, and recommended negotiation target
10. THE Mission Control UI SHALL display the intelligence brief alongside the offer with sections: "Company Intel", "Market Research", and "Recommended Counter-Offer"
11. THE ResearchAgent SHALL complete all research tasks within 15 seconds using parallel execution
12. WHEN research fails or returns insufficient data, THE Patron System SHALL proceed with standard triage and flag the Deal for manual research

### Requirement 2: Email Ingestion and Deal Triage with ADK Agents

**User Story:** As a creator, I want the system to automatically monitor my Gmail inbox for sponsorship offers using AI agents, so that I don't miss opportunities buried in email clutter.

#### Acceptance Criteria

1. WHEN a new email arrives in the monitored Gmail label, THE IngestionAgent SHALL retrieve the email content using the Gmail API custom tool
2. WHEN an email is retrieved, THE TriageAgent SHALL use Gemini function calling to classify the email type as spam, legitimate offer, or existing conversation
3. WHEN a legitimate offer is identified, THE Patron System SHALL create a new Deal record in Firestore Database
4. WHEN a Deal is created, THE TriageAgent SHALL use Gemini to extract key entities including brand name, offer amount, and contact email
5. THE Patron System SHALL display the triaged Deal in the Mission Control UI with status "Pending Review"

### Requirement 3: User Authorization and Control

**User Story:** As a creator, I want to review and approve sponsorship offers before the agent engages, so that I maintain control over which opportunities to pursue.

#### Acceptance Criteria

1. WHEN a new Deal appears in Mission Control UI, THE Patron System SHALL display the offer summary including brand name and proposed amount
2. THE Patron System SHALL provide an "Engage" button for user authorization
3. WHEN the user clicks "Engage", THE Patron System SHALL activate the autonomous negotiation workflow
4. THE Patron System SHALL prevent agent engagement without explicit user authorization

### Requirement 4: Policy-Based Negotiation Configuration

**User Story:** As a creator, I want to define my negotiation rules once, so that the agent can negotiate on my behalf according to my preferences.

#### Acceptance Criteria

1. THE Mission Control UI SHALL provide a Policy Editor interface for defining negotiation rules
2. THE Patron System SHALL store user policies in Firestore Database including minimum rate, deliverables, and usage rights limits
3. WHEN a user updates policies, THE Patron System SHALL persist the changes to Firestore Database within 2 seconds
4. THE Patron System SHALL retrieve user policies from Firestore Database before each negotiation round
5. THE Patron System SHALL apply user policies as constraints during all negotiation activities

### Requirement 5: Autonomous Multi-Round Negotiation with Gemini

**User Story:** As a creator, I want the agent to negotiate with brands autonomously over multiple email exchanges using Gemini AI, so that I don't spend hours crafting professional responses.

#### Acceptance Criteria

1. WHEN negotiation is activated, THE NegotiationAgent SHALL retrieve the user's policies from Firestore Database using PolicyAgent
2. WHEN brand offer terms do not meet user policies, THE DraftingAgent SHALL use Gemini Model to generate a professional counter-offer email
3. WHEN a draft is created, THE ReviewLoop LoopAgent SHALL validate the draft against user policies using a Writer-Critic pattern
4. THE ReviewLoop SHALL execute until the CriticAgent (LlmAgent with Gemini) approves the draft or maximum iterations are reached
5. WHEN a draft passes internal review, THE SendAgent SHALL send the email from the user's Gmail account using the Gmail API
6. WHEN a brand reply is received, THE Patron System SHALL analyze the new terms using Gemini and continue negotiation until terms align with user policies or maximum rounds are reached
7. THE Patron System SHALL update the Deal status in Mission Control UI after each negotiation round
8. THE NegotiationAgent SHALL maintain conversation context across multiple negotiation rounds using ADK Session State

### Requirement 6: Contract Analysis with Gemini Native PDF Support

**User Story:** As a creator, I want the system to analyze contract PDFs using Gemini AI and identify unfavorable terms, so that I don't accidentally agree to exploitative clauses.

#### Acceptance Criteria

1. WHEN a brand sends a contract PDF attachment, THE Patron System SHALL pass the PDF file directly to Gemini Model using native PDF support
2. THE ContractCriticAgent SHALL use Gemini Model with function calling to analyze the PDF and scan for red flag terms including "perpetuity", "in-perpetuity", "net 90", and "exclusivity"
3. THE ContractCriticAgent SHALL use Gemini reasoning to identify missing protective clauses including kill fee provisions
4. WHEN red flags are detected, THE ContractCriticAgent SHALL generate a structured JSON output with warnings and specific clause references
5. THE Patron System SHALL display detected red flags in the Mission Control UI with severity indicators
6. THE ContractCriticAgent SHALL use Gemini to provide suggested counter-language for each identified red flag

### Requirement 7: Final Approval and Decision Control

**User Story:** As a creator, I want to review negotiated terms and contract analysis before final acceptance, so that I make informed decisions about each deal.

#### Acceptance Criteria

1. WHEN negotiation reaches agreement, THE Patron System SHALL update Mission Control UI with status "Terms Agreed"
2. WHEN contract analysis is complete, THE Patron System SHALL display the final offer amount and all detected red flags
3. THE Mission Control UI SHALL provide "Accept Terms" and "Request Revisions" buttons for user decision
4. WHEN the user clicks "Accept Terms", THE Patron System SHALL move the Deal to "In-Progress" status
5. WHEN the user clicks "Request Revisions", THE Patron System SHALL re-activate the negotiation workflow with user-provided feedback

### Requirement 8: Deadline Tracking in Dashboard

**User Story:** As a creator, I want the system to track content deadlines after deal acceptance, so that I don't miss submission dates.

#### Acceptance Criteria

1. WHEN a Deal is accepted, THE Patron System SHALL extract content submission deadlines from the agreement using Gemini
2. WHEN deadlines are identified, THE Patron System SHALL store them in the Deal record in Firestore
3. THE Mission Control UI SHALL display a "Deadlines" section showing upcoming deadlines with brand name, deliverable, and due date
4. THE Mission Control UI SHALL sort deadlines chronologically and highlight deadlines within 3 days
5. THE Mission Control UI SHALL allow users to mark deadlines as complete
6. THE Patron System SHALL display deadline count badge in the navigation when deadlines are approaching

### Requirement 9: Cloud Run Architecture and Scalability

**User Story:** As a system operator, I want the architecture deployed on Cloud Run to handle long-running negotiations without blocking, so that the system scales efficiently and minimizes costs.

#### Acceptance Criteria

1. THE Patron System SHALL deploy a Cloud Run Service for the Mission Control UI web application
2. THE Patron System SHALL deploy a Cloud Run Service for the synchronous ADK API hosting CoordinatorAgent and TriageAgent
3. THE Patron System SHALL deploy a Cloud Run Worker Pool for asynchronous agent processing hosting NegotiationAgent and ContractCriticAgent
4. THE Patron System SHALL use Pub/Sub topics to decouple the API service from the worker pool
5. WHEN a user initiates engagement, THE API Cloud Run Service SHALL return a 202 Accepted response within 2 seconds
6. WHEN the API receives a request, THE Patron System SHALL publish a message to Pub/Sub topic with the deal ID
7. WHEN a Pub/Sub message is received, THE Cloud Run Worker Pool SHALL spin up an instance to process the task
8. WHEN an asynchronous task completes, THE Patron System SHALL update the Deal state in Firestore Database
9. THE Cloud Run Worker Pool SHALL scale instances to zero when no active processing is occurring
10. WHEN a brand reply arrives hours or days later, THE Patron System SHALL trigger worker processing via Pub/Sub message

### Requirement 10: CoordinatorAgent Implementation

**User Story:** As a system architect, I want a central CoordinatorAgent that intelligently delegates tasks to specialized agents, so that the system handles complex workflows efficiently.

#### Acceptance Criteria

1. THE Patron System SHALL implement a CoordinatorAgent using the ADK LlmAgent class with Gemini Model
2. THE CoordinatorAgent SHALL serve as the main API entry point for all user requests
3. WHEN a user request is received, THE CoordinatorAgent SHALL use LLM-driven reasoning to determine the appropriate sub-agent to handle the task
4. THE CoordinatorAgent SHALL delegate email ingestion tasks to IngestionAgent
5. THE CoordinatorAgent SHALL delegate email classification tasks to TriageAgent
6. THE CoordinatorAgent SHALL delegate negotiation tasks to NegotiationAgent
7. THE CoordinatorAgent SHALL delegate contract analysis tasks to ContractCriticAgent
8. THE CoordinatorAgent SHALL delegate research tasks to ResearchAgent
9. THE CoordinatorAgent SHALL delegate outbound prospecting tasks to ProspectingAgent
10. THE CoordinatorAgent SHALL delegate voice queries to KAI Agent
11. WHEN a sub-agent completes a task, THE CoordinatorAgent SHALL receive the result and update the Deal state accordingly
12. THE CoordinatorAgent SHALL maintain a registry of available agents and their capabilities

### Requirement 11: IngestionAgent Implementation

**User Story:** As a developer, I want an IngestionAgent that reliably reads Gmail threads, so that email data is consistently available to other agents.

#### Acceptance Criteria

1. THE Patron System SHALL implement an IngestionAgent using the ADK CustomAgent class
2. THE IngestionAgent SHALL implement a custom tool named read_gmail_thread using the Gmail API
3. WHEN invoked with a thread ID, THE IngestionAgent SHALL retrieve all messages in the Gmail thread
4. THE IngestionAgent SHALL extract sender email, subject line, body text, and attachment metadata from each message
5. THE IngestionAgent SHALL clean and normalize email text by removing HTML tags and formatting
6. THE IngestionAgent SHALL return a structured JSON object containing the conversation history
7. THE IngestionAgent SHALL handle Gmail API rate limits with exponential backoff retry logic
8. WHEN Gmail API authentication fails, THE IngestionAgent SHALL return a clear error message

### Requirement 12: TriageAgent Implementation

**User Story:** As a creator, I want emails automatically classified and key information extracted, so that I can quickly understand each opportunity.

#### Acceptance Criteria

1. THE Patron System SHALL implement a TriageAgent using the ADK LlmAgent class with Gemini function calling
2. THE TriageAgent SHALL define a classify_email function that returns email_type, confidence_score, and extracted_entities
3. WHEN analyzing an email, THE TriageAgent SHALL classify it as one of: spam, legitimate_offer, reply_to_negotiation, or unrelated
4. THE TriageAgent SHALL extract brand_name, contact_email, offer_amount, proposed_deliverables, and deadline from legitimate offers
5. WHEN offer_amount is mentioned in various formats, THE TriageAgent SHALL normalize it to a numeric value in USD
6. THE TriageAgent SHALL assign a confidence score between 0 and 1 for each classification
7. WHEN confidence score is below 0.7, THE TriageAgent SHALL flag the Deal for manual review
8. THE TriageAgent SHALL handle multi-language emails by detecting language and translating to English for processing

### Requirement 13: NegotiationAgent Orchestration

**User Story:** As a creator, I want a sophisticated negotiation workflow that ensures professional, policy-compliant responses, so that I maintain my brand reputation.

#### Acceptance Criteria

1. THE Patron System SHALL implement a NegotiationAgent using the ADK SequentialAgent class
2. THE NegotiationAgent SHALL orchestrate sub-agents in the following sequence: PolicyAgent, DraftingAgent, ReviewLoop, SendAgent
3. THE NegotiationAgent SHALL maintain negotiation state including current_round, last_offer_amount, and outstanding_issues
4. THE NegotiationAgent SHALL limit negotiations to a maximum of 5 rounds per Deal
5. WHEN maximum rounds are reached without agreement, THE NegotiationAgent SHALL escalate to user for manual intervention
6. THE NegotiationAgent SHALL use ADK Session State to persist conversation context across multiple days
7. WHEN a brand accepts terms, THE NegotiationAgent SHALL update Deal status to "Terms Agreed" and notify the user

### Requirement 14: PolicyAgent Implementation

**User Story:** As a creator, I want my negotiation rules consistently applied, so that agents never agree to terms below my standards.

#### Acceptance Criteria

1. THE Patron System SHALL implement a PolicyAgent as an ADK CustomAgent sub-agent of NegotiationAgent
2. THE PolicyAgent SHALL implement a custom tool named read_firestore_rules that queries Firestore
3. WHEN invoked, THE PolicyAgent SHALL retrieve user policies from the Firestore collection users/{userID}/policies
4. THE PolicyAgent SHALL return policies including min_rate, max_usage_rights_months, acceptable_deliverables, and red_flag_terms
5. THE PolicyAgent SHALL cache policies in memory for the duration of the negotiation session
6. WHEN policies are not found for a user, THE PolicyAgent SHALL return default conservative policies
7. THE PolicyAgent SHALL validate that all required policy fields are present before returning

### Requirement 15: DraftingAgent Implementation

**User Story:** As a creator, I want professionally written negotiation emails that reflect my voice, so that brands take me seriously.

#### Acceptance Criteria

1. THE Patron System SHALL implement a DraftingAgent as an ADK LlmAgent sub-agent of NegotiationAgent
2. THE DraftingAgent SHALL use Gemini Model to generate email responses
3. WHEN drafting, THE DraftingAgent SHALL receive email history, brand information, user policies, and current negotiation state
4. THE DraftingAgent SHALL generate responses that are professional, concise, and friendly in tone
5. THE DraftingAgent SHALL explicitly reference specific policy violations when countering offers
6. WHEN countering on price, THE DraftingAgent SHALL provide justification based on deliverables or market rates
7. THE DraftingAgent SHALL include a clear call-to-action in every email
8. THE DraftingAgent SHALL maintain consistent voice and style across multiple negotiation rounds

### Requirement 16: ReviewLoop and CriticAgent Implementation

**User Story:** As a creator, I want an internal quality check on drafted emails, so that agents never send messages that violate my policies.

#### Acceptance Criteria

1. THE Patron System SHALL implement a ReviewLoop using the ADK LoopAgent class as a sub-agent of NegotiationAgent
2. THE ReviewLoop SHALL orchestrate a Writer-Critic pattern between DraftingAgent and CriticAgent
3. THE Patron System SHALL implement a CriticAgent using the ADK LlmAgent class with Gemini Model
4. WHEN a draft is created, THE CriticAgent SHALL evaluate it against user policies for compliance
5. THE CriticAgent SHALL check that minimum rate requirements are met or exceeded in the draft
6. THE CriticAgent SHALL verify that usage rights terms do not exceed user-defined limits
7. THE CriticAgent SHALL ensure no red flag terms are accepted without user approval
8. WHEN the draft fails validation, THE CriticAgent SHALL provide specific feedback to the DraftingAgent
9. THE ReviewLoop SHALL iterate until the CriticAgent approves or maximum iterations (3) are reached
10. WHEN maximum iterations are reached without approval, THE ReviewLoop SHALL escalate to user for manual review

### Requirement 17: SendAgent Implementation

**User Story:** As a creator, I want approved emails sent reliably from my Gmail account, so that negotiations proceed without delays.

#### Acceptance Criteria

1. THE Patron System SHALL implement a SendAgent as an ADK CustomAgent sub-agent of NegotiationAgent
2. THE SendAgent SHALL implement a custom tool named send_gmail_reply using the Gmail API
3. WHEN invoked with approved draft text, THE SendAgent SHALL send the email from the user's Gmail account
4. THE SendAgent SHALL preserve the original thread by using the correct thread_id and in_reply_to headers
5. THE SendAgent SHALL add appropriate email metadata including subject line and recipient
6. WHEN sending succeeds, THE SendAgent SHALL return the sent message ID and timestamp
7. WHEN sending fails, THE SendAgent SHALL retry up to 3 times with exponential backoff
8. THE SendAgent SHALL log all sent emails to Firestore for audit trail purposes

### Requirement 18: ContractCriticAgent Implementation with Native PDF

**User Story:** As a creator, I want contracts automatically analyzed for unfavorable terms, so that I can make informed decisions quickly.

#### Acceptance Criteria

1. THE Patron System SHALL implement a ContractCriticAgent using the ADK LlmAgent class with Gemini Model
2. THE ContractCriticAgent SHALL accept PDF files directly and pass them to Gemini using native PDF support
3. THE ContractCriticAgent SHALL define a analyze_contract function that returns red_flags, missing_clauses, and recommendations
4. WHEN analyzing a contract, THE ContractCriticAgent SHALL scan for red flag terms: "perpetuity", "in-perpetuity", "exclusive", "exclusivity", "net 60", "net 90", "work for hire"
5. THE ContractCriticAgent SHALL identify missing protective clauses: kill fee, content approval rights, revision limits, payment terms
6. WHEN a red flag is detected, THE ContractCriticAgent SHALL extract the specific clause text and provide context
7. THE ContractCriticAgent SHALL assign severity levels (high, medium, low) to each red flag
8. THE ContractCriticAgent SHALL generate specific counter-language suggestions for each red flag
9. THE ContractCriticAgent SHALL return analysis results as structured JSON within 15 seconds

### Requirement 19: Deal State Management

**User Story:** As a creator, I want to track each deal's progress through clear states, so that I always know what stage each opportunity is in.

#### Acceptance Criteria

1. THE Patron System SHALL define the following Deal states: pending_review, negotiating, terms_agreed, contract_review, accepted, in_progress, completed, rejected
2. WHEN a new Deal is created, THE Patron System SHALL set initial state to pending_review
3. WHEN user clicks "Engage", THE Patron System SHALL transition state to negotiating
4. WHEN negotiation reaches agreement, THE Patron System SHALL transition state to terms_agreed
5. WHEN contract is received, THE Patron System SHALL transition state to contract_review
6. WHEN user accepts terms, THE Patron System SHALL transition state to accepted then in_progress
7. THE Patron System SHALL store all state transitions in Firestore with timestamp and triggering event
8. THE Patron System SHALL display current state prominently in Mission Control UI
9. THE Patron System SHALL allow users to manually transition deals to rejected state at any time

### Requirement 20: Mission Control UI Features

**User Story:** As a creator, I want a clean dashboard that shows what my agents are doing, so that I can monitor progress without getting overwhelmed.

#### Acceptance Criteria

1. THE Mission Control UI SHALL display all active Deals in a card-based layout
2. WHEN displaying a Deal, THE UI SHALL show brand name, current state, offer amount, and last activity timestamp
3. THE Mission Control UI SHALL provide real-time updates when agent status changes
4. THE Mission Control UI SHALL display agent activity logs showing which agent is currently working and what action it's performing
5. THE Mission Control UI SHALL provide a Policy Editor accessible from the main navigation
6. THE Mission Control UI SHALL display notifications when user action is required
7. THE Mission Control UI SHALL allow users to expand Deal cards to see full negotiation history
8. THE Mission Control UI SHALL use color coding to indicate Deal priority: green (on track), yellow (needs attention), red (blocked)
9. THE Mission Control UI SHALL be responsive and function on mobile devices

### Requirement 21: Policy Editor Interface

**User Story:** As a creator, I want to easily configure my negotiation rules, so that agents represent my interests accurately.

#### Acceptance Criteria

1. THE Policy Editor SHALL provide form fields for minimum rate, deliverables, usage rights duration, and custom red flag terms
2. THE Policy Editor SHALL validate that minimum rate is a positive number
3. THE Policy Editor SHALL provide dropdown options for common deliverables: video, photo, story, reel, blog post
4. THE Policy Editor SHALL allow users to specify usage rights in months (1, 6, 12, 24, or perpetuity)
5. THE Policy Editor SHALL provide a text area for adding custom red flag terms as comma-separated values
6. WHEN user saves policies, THE Policy Editor SHALL persist changes to Firestore within 2 seconds
7. THE Policy Editor SHALL display a success confirmation message after saving
8. THE Policy Editor SHALL pre-populate fields with existing policies when opened
9. THE Policy Editor SHALL provide tooltips explaining each policy field

### Requirement 22: Security and Authentication

**User Story:** As a creator, I want my Gmail access and personal data to be secure, so that my sensitive business information is protected.

#### Acceptance Criteria

1. THE Patron System SHALL authenticate users using Google OAuth 2.0 flow with offline access
2. THE Patron System SHALL request only required Gmail scopes: gmail.readonly, gmail.send, gmail.modify
3. THE Patron System SHALL store OAuth refresh tokens encrypted in Firestore
4. THE Patron System SHALL use Cloud Run service accounts for inter-service authentication
5. THE Patron System SHALL implement Firestore security rules that restrict users to their own data
6. THE Patron System SHALL encrypt sensitive data at rest using Google Cloud default encryption
7. THE Patron System SHALL use HTTPS for all client-server communication
8. THE Patron System SHALL not expose API keys, service account credentials, or OAuth tokens in client-side code
9. THE Patron System SHALL implement rate limiting on API endpoints to prevent abuse
10. THE Patron System SHALL log all authentication attempts and API access for security auditing

### Requirement 23: Firestore Data Model

**User Story:** As a developer, I want a well-structured data model in Firestore, so that data is organized, queryable, and scalable.

#### Acceptance Criteria

1. THE Patron System SHALL create a Firestore collection named users with documents keyed by user_id
2. THE users collection SHALL contain subcollections: policies, deals, profile, wishlist, and audit_logs
3. THE policies subcollection SHALL store documents with fields: min_rate, deliverables, max_usage_rights_months, red_flag_terms, updated_at
4. THE profile subcollection SHALL store documents with fields: creator_name, niche, follower_count, engagement_rate, social_links, portfolio_items, bio
5. THE wishlist subcollection SHALL store documents with fields: company_name, website_url, status, priority, added_at, last_outreach_at
6. THE deals subcollection SHALL store documents with fields: deal_id, brand_name, contact_email, offer_amount, state, created_at, updated_at, negotiation_history, deadlines
5. THE negotiation_history field SHALL be an array of objects containing: round, timestamp, agent, action, message_text
6. THE audit_logs subcollection SHALL store all agent actions with timestamp, agent_name, action_type, and result
7. THE Patron System SHALL create indexes on deals.state and deals.updated_at for efficient querying
8. THE Patron System SHALL implement Firestore security rules that enforce user-level data isolation
9. THE Patron System SHALL use Firestore transactions when updating Deal state to prevent race conditions

### Requirement 24: Pub/Sub Event Architecture

**User Story:** As a system architect, I want event-driven communication between services, so that the system is decoupled and scalable.

#### Acceptance Criteria

1. THE Patron System SHALL create a Pub/Sub topic named negotiate-task for negotiation workflow events
2. THE Patron System SHALL create a Pub/Sub topic named analyze-contract for contract analysis events
3. THE Patron System SHALL create a Pub/Sub topic named email-received for incoming email notifications
4. WHEN user clicks "Engage", THE API Cloud Run Service SHALL publish a message to negotiate-task with deal_id and user_id
5. WHEN a contract is received, THE API Cloud Run Service SHALL publish a message to analyze-contract with deal_id and contract_url
6. THE Cloud Run Worker Pool SHALL subscribe to negotiate-task and analyze-contract topics
7. WHEN a Pub/Sub message is received, THE Worker Pool SHALL acknowledge the message only after successful processing
8. THE Patron System SHALL implement dead letter queues for failed message processing
9. THE Patron System SHALL set message retention to 7 days for all topics
10. THE Patron System SHALL include message attributes: user_id, deal_id, timestamp, event_type in all published messages

### Requirement 25: Cloud Run Service Configuration

**User Story:** As a developer, I want Cloud Run services configured with sensible defaults, so that the system runs reliably for the hackathon demo.

#### Acceptance Criteria

1. THE Patron System SHALL deploy three Cloud Run services: Mission Control UI, ADK API, and Worker Pool
2. THE Patron System SHALL use Cloud Run default memory and CPU settings for initial deployment
3. THE Patron System SHALL set minimum instances to 0 for all services to minimize costs
4. THE Patron System SHALL configure request timeout to 60 seconds for UI and API, 300 seconds for Worker Pool
5. THE Patron System SHALL enable Cloud Run automatic logging to Cloud Logging

### Requirement 26: ADK Deployment and Configuration

**User Story:** As a developer, I want streamlined ADK agent deployment, so that I can iterate quickly during the hackathon.

#### Acceptance Criteria

1. THE Patron System SHALL use the adk deploy cloud_run command to deploy agent services
2. THE Patron System SHALL define all agents in an ADK configuration file
3. THE Patron System SHALL configure Gemini model to use gemini-2.0-flash-exp for all agents
4. THE Patron System SHALL set temperature to 0.3 for DraftingAgent and 0.1 for CriticAgent
5. THE Patron System SHALL use environment variables for API keys and credentials

### Requirement 27: Gmail API Integration

**User Story:** As a creator, I want reliable Gmail integration, so that emails are read and sent without errors.

#### Acceptance Criteria

1. THE Patron System SHALL use Gmail API v1 for all email operations
2. THE Patron System SHALL monitor Gmail by polling every 5 minutes for new messages in the "Sponsorships" label
3. THE Patron System SHALL handle Gmail API rate limits with exponential backoff
4. THE Patron System SHALL download PDF contract attachments from emails
5. THE Patron System SHALL preserve email threading by maintaining thread IDs and reply headers
6. THE Patron System SHALL log Gmail API errors to Cloud Logging

### Requirement 28: Deadline Display in Mission Control

**User Story:** As a creator, I want to see all my content deadlines in one place, so that I can manage my deliverables effectively.

#### Acceptance Criteria

1. THE Mission Control UI SHALL display a "Upcoming Deadlines" widget on the main dashboard
2. THE widget SHALL show brand name, deliverable type, and due date for each deadline
3. THE widget SHALL highlight deadlines that are within 3 days in yellow and overdue in red
4. THE Mission Control UI SHALL allow users to filter deadlines by status: upcoming, this week, overdue
5. WHEN a user clicks on a deadline, THE UI SHALL navigate to the associated Deal details page

### Requirement 29: Error Handling and Resilience

**User Story:** As a user, I want the system to handle errors gracefully, so that temporary failures don't break my workflows.

#### Acceptance Criteria

1. THE Patron System SHALL implement try-catch blocks around all external API calls
2. WHEN an agent encounters an error, THE Patron System SHALL log the error to Cloud Logging with context
3. WHEN a recoverable error occurs, THE Patron System SHALL retry the operation up to 3 times with exponential backoff
4. WHEN a non-recoverable error occurs, THE Patron System SHALL update Deal state to "error" and display an error message in the UI
5. THE Patron System SHALL provide user-friendly error messages that explain what went wrong
6. THE Mission Control UI SHALL display error notifications with a "Retry" button when applicable

### Requirement 30: Basic Logging and Monitoring

**User Story:** As a developer, I want basic logging for debugging, so that I can troubleshoot issues during the hackathon.

#### Acceptance Criteria

1. THE Patron System SHALL log all agent actions to Cloud Logging with structured JSON format
2. THE Patron System SHALL log agent execution start and completion times
3. THE Patron System SHALL log all API errors with error messages and stack traces
4. THE Patron System SHALL use Cloud Run's automatic logging integration
5. THE Mission Control UI SHALL display a simple activity log showing recent agent actions for each Deal

### Requirement 31: Dream Company Wishlist Management

**User Story:** As a creator, I want to maintain a wishlist of brands I want to work with, so that the agent can proactively reach out on my behalf.

#### Acceptance Criteria

1. THE Mission Control UI SHALL provide a "Dream Companies" section where users can add target brands
2. WHEN adding a company, THE user SHALL provide the company name and optionally a website URL
3. THE Patron System SHALL store wishlist entries in Firestore under users/{userID}/wishlist collection
4. THE wishlist document SHALL contain fields: company_name, website_url, status, added_at, last_outreach_at
5. THE Mission Control UI SHALL display wishlist status for each company: pending, researching, drafted, sent, replied, rejected
6. THE Patron System SHALL allow users to set priority levels (high, medium, low) for wishlist companies
7. THE Mission Control UI SHALL allow users to remove companies from the wishlist
8. THE Patron System SHALL prevent duplicate entries for the same company
9. THE Mission Control UI SHALL display the total number of wishlist companies and breakdown by status

### Requirement 32: Proactive Outbound Prospecting Agent

**User Story:** As a creator, I want the agent to automatically research wishlist companies and draft personalized outreach emails, so that I can land deals with my dream brands.

#### Acceptance Criteria

1. THE Patron System SHALL implement a ProspectingAgent using the ADK SequentialAgent class
2. WHEN a company is added to the wishlist, THE CoordinatorAgent SHALL trigger the ProspectingAgent workflow
3. THE ProspectingAgent SHALL use the google_search tool to find the company's official domain if not provided
4. THE ProspectingAgent SHALL implement a custom find_contact tool that integrates with email-finding APIs (Hunter.io, Snov.io, or Apollo.io)
5. THE find_contact tool SHALL search for marketing, brand partnerships, or influencer relations contact emails
6. THE ProspectingAgent SHALL use a custom browser tool to research the company's recent product launches, campaigns, and news
7. THE ProspectingAgent SHALL use Gemini Model to identify personalization hooks from the research (e.g., new product launch, recent campaign)
8. THE ProspectingAgent SHALL delegate email drafting to the DraftingAgent with context: company research, personalization hooks, and user's portfolio
9. THE DraftingAgent SHALL generate a human-like, personalized cold outreach email that references specific company activities
10. THE outreach email SHALL include a specific content idea tailored to the company's brand and recent activities
11. THE Mission Control UI SHALL display drafted outreach emails in an "Outbound Queue" for user approval
12. THE ProspectingAgent SHALL complete research and drafting within 30 seconds
13. WHEN contact email cannot be found, THE ProspectingAgent SHALL flag the company for manual research

### Requirement 33: Outbound Email Approval and Tracking

**User Story:** As a creator, I want to review and approve outbound emails before they're sent, so that I maintain control over my brand voice.

#### Acceptance Criteria

1. THE Mission Control UI SHALL display an "Outbound Queue" section showing all drafted prospecting emails
2. WHEN displaying a draft, THE UI SHALL show: company name, found contact email, personalization summary, and full email text
3. THE UI SHALL provide "Approve & Send" and "Edit Draft" buttons for each outbound email
4. WHEN user clicks "Approve & Send", THE SendAgent SHALL send the email from the user's Gmail account
5. WHEN user clicks "Edit Draft", THE UI SHALL allow inline editing of the email text
6. WHEN an outbound email is sent, THE Patron System SHALL update wishlist status to "sent"
7. THE Patron System SHALL automatically add the sent email's thread to the monitoring list
8. WHEN a reply is received to an outbound email, THE Patron System SHALL create a new Deal and trigger the standard negotiation workflow
9. THE Patron System SHALL track outreach metrics: emails sent, reply rate, deals initiated from outreach
10. THE Mission Control UI SHALL display outreach performance metrics in a dashboard

### Requirement 34: Automated Email Thread Tracking

**User Story:** As a creator, I want the system to automatically track outbound emails and notify me when brands reply, so that I never miss an opportunity.

#### Acceptance Criteria

1. THE Patron System SHALL maintain a tracking list of all sent outbound email thread IDs in Firestore
2. THE Patron System SHALL monitor tracked threads for new replies using Gmail API push notifications
3. WHEN a reply is detected on a tracked thread, THE Patron System SHALL trigger the IngestionAgent to read the reply
4. THE Patron System SHALL create a new Deal record for the reply with source marked as "outbound_prospecting"
5. THE Patron System SHALL link the new Deal to the original wishlist company entry
6. THE Mission Control UI SHALL display a notification badge when replies are received on outbound emails
7. THE Patron System SHALL update wishlist company status to "replied" when a response is received
8. THE Patron System SHALL stop tracking a thread after 30 days of no reply
9. THE Patron System SHALL allow users to manually mark threads as "no longer tracking"

### Requirement 35: ResearchAgent Implementation

**User Story:** As a developer, I want a specialized ResearchAgent that efficiently gathers intelligence on companies, so that the system provides valuable context for negotiations.

#### Acceptance Criteria

1. THE Patron System SHALL implement a ResearchAgent using the ADK ParallelAgent class
2. THE ResearchAgent SHALL execute multiple research tasks concurrently to minimize latency
3. THE ResearchAgent SHALL implement a google_search custom tool using the Google Search API or SerpAPI
4. THE ResearchAgent SHALL implement a browser custom tool using Browserbase, Firecrawl, or Playwright
5. THE browser tool SHALL extract text content from web pages and return structured data
6. THE ResearchAgent SHALL implement rate limiting to avoid overwhelming external APIs
7. THE ResearchAgent SHALL cache research results in Firestore for 7 days to reduce redundant API calls
8. WHEN researching a company, THE ResearchAgent SHALL gather: company description, employee count, recent news, social media presence, and industry
9. THE ResearchAgent SHALL use Gemini Model to summarize research findings into actionable insights
10. THE ResearchAgent SHALL handle research failures gracefully and return partial results when available

### Requirement 36: Email Finding Integration

**User Story:** As a creator, I want the system to automatically find the right contact person at target companies, so that my outreach reaches decision-makers.

#### Acceptance Criteria

1. THE Patron System SHALL implement a find_contact custom tool as part of the ProspectingAgent
2. THE find_contact tool SHALL integrate with at least one email-finding service API (Hunter.io, Snov.io, or Apollo.io)
3. WHEN searching for contacts, THE tool SHALL prioritize roles: "Brand Partnerships", "Influencer Marketing", "Marketing Manager", "CMO"
4. THE tool SHALL return contact information including: email, name, job title, and confidence score
5. THE tool SHALL validate email format and check for common patterns before returning results
6. WHEN multiple contacts are found, THE tool SHALL rank them by relevance to influencer partnerships
7. THE tool SHALL respect API rate limits and implement caching to reduce costs
8. WHEN no contacts are found, THE tool SHALL return a clear message indicating manual research is needed
9. THE Patron System SHALL store found contact information in Firestore linked to the wishlist company
10. THE Patron System SHALL allow users to manually override or add contact information

### Requirement 37: Real-time Agent Status Updates with WebSockets

**User Story:** As a creator, I want to see live updates of what agents are doing, so that I can monitor progress in real-time without refreshing the page.

#### Acceptance Criteria

1. THE API Cloud Run Service SHALL implement WebSocket support using Socket.io or native WebSocket protocol
2. THE Mission Control UI SHALL establish a WebSocket connection to the API service on page load
3. WHEN an agent starts executing a task, THE Patron System SHALL emit a status event with agent name, action, and deal ID
4. WHEN an agent completes a task, THE Patron System SHALL emit a completion event with results
5. THE Mission Control UI SHALL display a live activity feed showing agent actions in real-time
6. THE activity feed SHALL show: timestamp, agent name, action description, and status (in-progress, completed, failed)
7. THE Mission Control UI SHALL update Deal cards in real-time when agent status changes
8. THE WebSocket connection SHALL automatically reconnect if disconnected
9. THE Patron System SHALL maintain WebSocket connections for up to 60 minutes
10. THE Mission Control UI SHALL display a connection status indicator (connected, disconnected, reconnecting)

### Requirement 38: User Profile and Portfolio Management

**User Story:** As a creator, I want to maintain my profile and portfolio information, so that agents can use it for personalized outreach and negotiations.

#### Acceptance Criteria

1. THE Mission Control UI SHALL provide a "Profile" section accessible from the main navigation
2. THE Profile editor SHALL include fields for: creator name, niche/category, follower count, engagement rate, content platforms
3. THE Profile editor SHALL allow users to add social media links (Instagram, TikTok, YouTube, Twitter)
4. THE Profile editor SHALL allow users to upload or link to content examples (up to 5 portfolio pieces)
5. THE Profile editor SHALL include a bio/pitch text area (max 500 characters)
6. THE Patron System SHALL store profile data in Firestore under users/{userID}/profile
7. WHEN user saves profile, THE Patron System SHALL persist changes within 2 seconds
8. THE ProspectingAgent SHALL retrieve user profile data when drafting outbound emails
9. THE DraftingAgent SHALL reference user's niche and follower count when negotiating rates
10. THE Mission Control UI SHALL display profile completion percentage and prompt users to complete missing fields

### Requirement 39: Demo and Sandbox Mode

**User Story:** As a developer, I want a demo mode with mock data, so that I can demonstrate the system without connecting to real Gmail accounts.

#### Acceptance Criteria

1. THE Mission Control UI SHALL provide a "Demo Mode" toggle in the settings
2. WHEN Demo Mode is enabled, THE Patron System SHALL use mock email data instead of Gmail API
3. THE Patron System SHALL pre-populate demo mode with 5 realistic sponsorship email scenarios
4. THE demo scenarios SHALL include: low-ball offer, fair offer, contract with red flags, outbound reply, and multi-round negotiation
5. WHEN Demo Mode is enabled, THE agents SHALL process mock emails and generate real responses
6. THE SendAgent SHALL simulate sending emails in demo mode without actually using Gmail API
7. THE Mission Control UI SHALL display a "DEMO MODE" banner when active
8. THE Patron System SHALL allow switching between demo and live mode without losing data
9. THE demo data SHALL include mock brand names, offer amounts, and contract PDFs
10. THE Patron System SHALL reset demo data to initial state when user clicks "Reset Demo"

### Requirement 40: Deal Analytics Dashboard

**User Story:** As a creator, I want to see analytics about my deals, so that I can track my success and improve my negotiation strategy.

#### Acceptance Criteria

1. THE Mission Control UI SHALL provide an "Analytics" section accessible from the main navigation
2. THE Analytics dashboard SHALL display total number of deals by status (pending, negotiating, accepted, rejected)
3. THE Analytics dashboard SHALL calculate and display average deal value across all accepted deals
4. THE Analytics dashboard SHALL calculate and display negotiation success rate (accepted / total)
5. THE Analytics dashboard SHALL display average number of negotiation rounds per deal
6. THE Analytics dashboard SHALL show a timeline chart of deals over time (last 30 days)
7. THE Analytics dashboard SHALL display top 5 brands by deal value
8. THE Analytics dashboard SHALL show outbound prospecting metrics: emails sent, reply rate, conversion rate
9. THE Analytics dashboard SHALL display contract red flag statistics (most common red flags encountered)
10. THE Analytics dashboard SHALL allow filtering by date range (last 7 days, 30 days, 90 days, all time)

### Requirement 41: KAI Voice Assistant

**User Story:** As a creator, I want a voice assistant named KAI that I can talk to about my deals and get instant answers, so that I can manage my business hands-free.

#### Acceptance Criteria

1. THE Patron System SHALL implement a KAI Agent using the ADK LlmAgent class with Gemini Model
2. THE Mission Control UI SHALL provide a "Talk to KAI" button that activates voice input
3. THE UI SHALL use Web Speech API to capture user voice input and convert to text
4. WHEN user speaks a command, THE UI SHALL send the text to the KAI Agent via API
5. THE KAI Agent SHALL implement custom tools: query_deals, get_analytics, get_deal_details, analyze_contract
6. THE KAI Agent SHALL interpret natural language commands and determine appropriate tool to use
7. THE KAI Agent SHALL generate natural language responses based on retrieved data
8. THE Patron System SHALL use Google Cloud Text-to-Speech API with Chirp 3 HD voices to convert KAI's text responses to natural-sounding speech
9. THE UI SHALL play KAI's voice response through the browser
10. THE KAI Agent SHALL support commands including: "Show me active deals", "What's my success rate?", "Tell me about [Brand] deal", "Should I accept this contract?", "What's my average deal value?"
11. THE Mission Control UI SHALL display a visual indicator when KAI is listening and when KAI is speaking
12. THE KAI Agent SHALL maintain conversation context for follow-up questions within a session
13. THE Patron System SHALL log all KAI interactions to Firestore for analytics

### Requirement 42: KAI Agent Implementation

**User Story:** As a developer, I want a specialized KAI agent with custom tools, so that voice commands can retrieve and analyze deal data effectively.

#### Acceptance Criteria

1. THE Patron System SHALL implement a KAI Agent as an ADK LlmAgent with Gemini Model
2. THE KAI Agent SHALL implement a query_deals custom tool that searches Firestore for deals matching criteria
3. THE KAI Agent SHALL implement a get_analytics custom tool that calculates deal metrics
4. THE KAI Agent SHALL implement a get_deal_details custom tool that retrieves full information for a specific deal
5. THE KAI Agent SHALL implement an analyze_contract custom tool that summarizes red flags for a deal
6. THE KAI Agent SHALL use Gemini function calling to determine which tool to invoke based on user query
7. THE KAI Agent SHALL format responses in natural, conversational language
8. THE KAI Agent SHALL handle ambiguous queries by asking clarifying questions
9. THE KAI Agent SHALL provide context-aware responses based on current user session
10. THE KAI Agent SHALL return structured data that can be easily converted to speech



### Requirement 43: Landing Page with Dual-Path Entry

**User Story:** As a hackathon judge or potential user, I want a beautiful landing page that lets me instantly try the demo or sign up with Gmail, so that I can evaluate or use Patron with minimal friction.

#### Acceptance Criteria

1. THE Patron System SHALL provide a landing page as the primary entry point at the root URL
2. THE landing page SHALL display a hero section with clear value proposition: "Your AI Business Manager for Brand Sponsorships"
3. THE landing page SHALL provide two prominent call-to-action buttons: "Try Demo" and "Sign Up with Gmail"
4. THE "Try Demo" button SHALL be styled as the primary CTA with emoji icon 🎭 and "No signup required" badge
5. THE "Sign Up with Gmail" button SHALL be styled as the secondary CTA with Google icon
6. THE landing page SHALL include an animated dashboard preview showing live agent activity
7. THE landing page SHALL display a trust bar with fictional brand logos (FitFlow Athletic, GreenLeaf Nutrition, etc.)
8. THE landing page SHALL showcase 5 key features in an interactive tabbed interface: Auto-Negotiate, Contract Analysis, Company Research, Outbound Prospecting, Voice Assistant
9. THE landing page SHALL include a "Demo vs Live Mode" comparison section with side-by-side cards
10. THE comparison section SHALL include a table showing feature differences between Demo and Live modes
11. THE landing page SHALL display a judge-specific callout: "Hackathon Judges: Start with Demo Mode"
12. THE landing page SHALL include 3 creator testimonials with fictional names and follower counts
13. THE landing page SHALL display 4 key metrics: "90% Time Saved", "68% Success Rate", "2.4 Avg Rounds", "< 15s Research Time"
14. THE landing page SHALL include a final CTA section with gradient background before the footer
15. THE landing page SHALL implement a sticky navigation bar with "Try Demo" and "Sign Up" buttons
16. THE landing page SHALL provide a floating action button (FAB) on mobile devices for quick demo access
17. THE landing page SHALL use Patron UX/UI Design System colors, typography, spacing, and animations
18. THE landing page SHALL be fully responsive across mobile (< 768px), tablet (768-1023px), and desktop (≥ 1024px) breakpoints
19. THE landing page SHALL implement scroll-triggered animations using Framer Motion
20. THE landing page SHALL meet WCAG 2.1 AA accessibility standards
21. THE landing page SHALL load in under 2 seconds on 3G connections
22. THE landing page SHALL include proper SEO metadata and structured data
23. THE landing page SHALL track analytics events for CTA clicks, scroll depth, and conversions
24. WHEN user clicks "Try Demo", THE Patron System SHALL navigate to /demo with demo mode enabled
25. WHEN user clicks "Sign Up with Gmail", THE Patron System SHALL initiate Google OAuth 2.0 flow

