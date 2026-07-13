🚨 Severity: HIGH
💡 Vulnerability: API keys could potentially be used to manage (create, list, revoke) other API keys, bypassing intended JWT-only authentication requirements.
🎯 Impact: Privilege escalation or persistence if an API key is compromised, allowing an attacker to generate new "backdoor" API keys.
🔧 Fix: Created a strict `require_jwt` FastAPI dependency that explicitly rejects API key authentication (`is_api_key=True`) and applied it to all API key management endpoints.
✅ Verification: Ensure the updated endpoints reject requests using API keys, while allowing requests authenticated via JWTs. Verified code modifications locally.
