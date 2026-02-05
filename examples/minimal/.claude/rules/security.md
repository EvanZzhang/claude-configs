# Security Rules

## No Hardcoded Secrets

NEVER commit secrets to code. Use environment variables.

```typescript
// NEVER
const apiKey = "sk-proj-xxxxx"

// ALWAYS
const apiKey = process.env.API_KEY
if (!apiKey) {
  throw new Error('API_KEY environment variable is not configured')
}
```

## Input Validation

ALWAYS validate user input before processing:

```typescript
import { z } from 'zod'

const userSchema = z.object({
  email: z.string().email(),
  name: z.string().min(1).max(100),
  age: z.number().int().min(0).max(150)
})

const validated = userSchema.parse(input)
```

## SQL Injection Prevention

ALWAYS use parameterized queries:

```typescript
// NEVER: String concatenation
const query = `SELECT * FROM users WHERE id = '${userId}'`

// ALWAYS: Parameterized queries
const query = 'SELECT * FROM users WHERE id = $1'
const result = await db.query(query, [userId])
```

## Security Checklist

Before any commit:
- [ ] No hardcoded secrets (API keys, passwords, tokens)
- [ ] All user inputs validated
- [ ] SQL queries use parameterized statements
- [ ] HTML output is sanitized (XSS prevention)
- [ ] Error messages do not leak sensitive data
- [ ] Authentication and authorization verified on all endpoints
