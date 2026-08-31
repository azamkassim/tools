# Security and entitlement boundary

This bootstrap deliberately does not:
- modify the Grok/xAI APK;
- spoof subscription state;
- hook billing or entitlement checks;
- patch signatures;
- bypass authentication;
- redistribute xAI proprietary code.

It uses an open-source Android client and official/public model/search interfaces instead.

API keys, when used, should be entered only into the client at runtime. Do not commit keys to Git.
For confidential or regulated work, prefer local/on-device models and do not send internal/customer data to public search or external model APIs unless your organisation explicitly permits it.
