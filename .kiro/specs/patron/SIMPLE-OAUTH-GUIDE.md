# Simple OAuth Implementation Guide
## 3-Step Gmail Integration for Hackathon

---

## Overview

**Total Complexity:** LOW  
**Implementation Time:** 1-2 hours  
**Lines of Code:** ~50 lines  
**Libraries:** `google-auth-library` (official Google library)

---

## The 3 Steps

### Step 1: Redirect to Google (5 lines)

```tsx
// app/auth/page.tsx
export default function SignUp() {
  const GOOGLE_OAUTH_URL = 
    `https://accounts.google.com/o/oauth2/v2/auth?` +
    `client_id=${process.env.NEXT_PUBLIC_GOOGLE_CLIENT_ID}&` +
    `redirect_uri=${process.env.NEXT_PUBLIC_REDIRECT_URI}&` +
    `response_type=code&` +
    `scope=https://www.googleapis.com/auth/gmail.readonly https://www.googleapis.com/auth/gmail.send&` +
    `access_type=offline&` +
    `prompt=consent`;
  
  return (
    <button onClick={() => window.location.href = GOOGLE_OAUTH_URL}>
      <GoogleIcon />
      Sign Up with Gmail
    </button>
  );
}
```

---

### Step 2: Handle Callback (20 lines)

```tsx
// app/auth/callback/page.tsx
import { google } from 'googleapis';
import { db } from '@/lib/firestore';

export default async function Callback({ searchParams }) {
  const code = searchParams.code;
  
  // Exchange code for tokens
  const oauth2Client = new google.auth.OAuth2(
    process.env.GOOGLE_CLIENT_ID,
    process.env.GOOGLE_CLIENT_SECRET,
    process.env.REDIRECT_URI
  );
  
  const { tokens } = await oauth2Client.getToken(code);
  const { access_token, refresh_token } = tokens;
  
  // Create user ID (use email or generate)
  const userId = generateUserId(); // or use tokens.email
  
  // Store refresh token in Firestore (encrypted)
  await db.collection('users').doc(userId).set({
    gmail_refresh_token: encrypt(refresh_token),
    gmail_connected: true,
    connected_at: new Date().toISOString()
  });
  
  // Redirect to dashboard
  redirect('/dashboard');
}
```

---

### Step 3: Use Gmail API (25 lines)

```python
# agents/ingestion.py
from google.oauth2.credentials import Credentials
from googleapiclient.discovery import build
from google.cloud import firestore

def read_gmail(user_id: str):
    # Get refresh token from Firestore
    db = firestore.Client()
    user_doc = db.collection('users').document(user_id).get()
    user_data = user_doc.to_dict()
    
    refresh_token = decrypt(user_data['gmail_refresh_token'])
    
    # Create credentials (Google handles token refresh automatically!)
    creds = Credentials(
        token=None,
        refresh_token=refresh_token,
        token_uri='https://oauth2.googleapis.com/token',
        client_id=os.getenv('GOOGLE_CLIENT_ID'),
        client_secret=os.getenv('GOOGLE_CLIENT_SECRET')
    )
    
    # Build Gmail service
    service = build('gmail', 'v1', credentials=creds)
    
    # Read messages
    results = service.users().messages().list(
        userId='me',
        labelIds=['Sponsorships'],
        maxResults=10
    ).execute()
    
    messages = results.get('messages', [])
    return messages
```

---

## That's It!

**Total:** 50 lines of code, 3 simple steps.

---

## Setup (5 minutes)

### 1. Get OAuth Credentials

```bash
# Go to Google Cloud Console
# https://console.cloud.google.com/apis/credentials

# Create OAuth 2.0 Client ID
# Application type: Web application
# Authorized redirect URIs: https://your-app.run.app/auth/callback

# Copy Client ID and Client Secret
```

### 2. Set Environment Variables

```bash
# .env.local
NEXT_PUBLIC_GOOGLE_CLIENT_ID=your_client_id
GOOGLE_CLIENT_SECRET=your_client_secret
NEXT_PUBLIC_REDIRECT_URI=https://your-app.run.app/auth/callback
```

### 3. Install Library

```bash
npm install googleapis google-auth-library
```

---

## What Google's Library Handles Automatically

✅ **Token Refresh** - Automatically refreshes expired access tokens  
✅ **Token Storage** - Manages token lifecycle  
✅ **Error Handling** - Retries on transient failures  
✅ **Rate Limiting** - Handles API quotas  
✅ **Scopes** - Validates permissions  

**You don't need to worry about any of this!**

---

## Common Pitfalls (and How to Avoid)

### ❌ Pitfall 1: Forgetting `access_type=offline`
**Problem:** Won't get refresh token  
**Solution:** Always include `access_type=offline` in OAuth URL

### ❌ Pitfall 2: Not encrypting refresh token
**Problem:** Security risk  
**Solution:** Use simple encryption before storing in Firestore

```typescript
import crypto from 'crypto';

function encrypt(text: string): string {
  const cipher = crypto.createCipher('aes-256-cbc', process.env.ENCRYPTION_KEY);
  return cipher.update(text, 'utf8', 'hex') + cipher.final('hex');
}

function decrypt(encrypted: string): string {
  const decipher = crypto.createDecipher('aes-256-cbc', process.env.ENCRYPTION_KEY);
  return decipher.update(encrypted, 'hex', 'utf8') + decipher.final('utf8');
}
```

### ❌ Pitfall 3: Wrong redirect URI
**Problem:** OAuth fails with "redirect_uri_mismatch"  
**Solution:** Ensure redirect URI in code matches Google Console exactly

---

## Testing

### Local Development

```bash
# Use ngrok for local testing
ngrok http 3000

# Update redirect URI to ngrok URL
https://abc123.ngrok.io/auth/callback
```

### Production

```bash
# Deploy to Cloud Run first
gcloud run deploy patron-ui --source .

# Get URL
gcloud run services describe patron-ui --format='value(status.url)'

# Update redirect URI
https://patron-ui-xyz.run.app/auth/callback
```

---

## Demo Mode vs Live Mode

### Demo Mode (No OAuth)
```typescript
const isDemoMode = true;

if (isDemoMode) {
  // Use mock data
  return DEMO_DEALS;
} else {
  // Use real Gmail API
  return await readGmail(userId);
}
```

### Live Mode (With OAuth)
```typescript
const isDemoMode = false;

// OAuth flow runs
// Real Gmail integration works
```

---

## Troubleshooting

### Issue: "Invalid grant" error
**Cause:** Refresh token expired or revoked  
**Solution:** User needs to re-authenticate (redirect to OAuth again)

### Issue: "Insufficient permissions" error
**Cause:** Missing scopes  
**Solution:** Add required scopes to OAuth URL

### Issue: "Rate limit exceeded" error
**Cause:** Too many API calls  
**Solution:** Implement caching, reduce polling frequency

---

## Summary

**OAuth is simple:**
1. Redirect to Google (1 URL)
2. Handle callback (1 API route)
3. Use Gmail API (Google's library does the rest)

**Total time:** 1-2 hours  
**Total code:** ~50 lines  
**Complexity:** LOW

**You've got this!** 🚀

