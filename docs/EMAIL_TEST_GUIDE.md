# Email Testing Guide

## Quick Test

1. **Test Email Endpoint:**
   ```bash
   curl -X POST http://localhost:3000/auth/test-email \
     -H "Content-Type: application/json" \
     -d '{"email": "your-email@example.com"}'
   ```

2. **Or use the test script:**
   ```bash
   ./test-email.sh your-email@example.com
   ```

## Common Issues & Solutions

### Issue 1: Office365 Authentication
- **Problem**: Office365 requires app-specific passwords or modern authentication
- **Solution**: 
  - Use an app password instead of your regular password
  - Enable "Less secure app access" (if available)
  - Or use OAuth2 authentication

### Issue 2: SMTP_SENDER vs SMTP_USER mismatch
- **Problem**: The "from" email doesn't match the authenticated user
- **Current Config**:
  - SMTP_USER: `no-reply@av-worx.com`
  - SMTP_SENDER: `no-reply@rosievision.ai`
- **Solution**: These should match! Office365 will reject emails if the sender doesn't match the authenticated account.

### Issue 3: Special Characters in Password
- **Problem**: Password contains special characters that need escaping
- **Current Password**: `K^707000463155af` (contains `^`)
- **Solution**: Ensure password is properly quoted in .env file

### Issue 4: TLS/SSL Configuration
- **Problem**: Office365 requires specific TLS settings
- **Solution**: Already configured in the updated email service

## Check Backend Logs

```bash
# Docker logs
docker logs pricepulse-backend | grep -i email

# Or follow logs in real-time
docker logs -f pricepulse-backend
```

## Expected Response

**Success:**
```json
{
  "success": true,
  "message": "Test email sent successfully to your-email@example.com",
  "details": {
    "messageId": "...",
    "from": "no-reply@rosievision.ai",
    "to": "your-email@example.com"
  }
}
```

**Failure:**
```json
{
  "success": false,
  "message": "Error description",
  "details": {
    "error": "Detailed error message",
    "code": "Error code",
    "smtpHost": "smtp.office365.com",
    "smtpPort": 587
  }
}
```
