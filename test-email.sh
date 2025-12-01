#!/bin/bash

echo "Testing Email Configuration..."
echo "================================"
echo ""

# Get the email from user or use default
EMAIL=${1:-"test@example.com"}

echo "Sending test email to: $EMAIL"
echo ""

# Test the email endpoint
curl -X POST http://localhost:3000/auth/test-email \
  -H "Content-Type: application/json" \
  -d "{\"email\": \"$EMAIL\"}" \
  | jq '.'

echo ""
echo "================================"
echo "Check the backend logs for detailed error information"
