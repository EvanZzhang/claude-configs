# Coding Style

## Immutability (CRITICAL)

ALWAYS create new objects. NEVER mutate existing ones.

```javascript
// WRONG: Mutation
function updateUser(user, name) {
  user.name = name
  return user
}

// CORRECT: Immutability
function updateUser(user, name) {
  return { ...user, name }
}
```

## Small Files

- Target 200-400 lines per file, 800 max
- Extract utilities from large components
- Organize by feature/domain, not by type
- High cohesion, low coupling

## Small Functions

- Functions should be under 50 lines
- Each function does one thing well
- No deep nesting (4 levels max)

## Error Handling

ALWAYS handle errors with meaningful messages:

```typescript
try {
  const result = await riskyOperation()
  return result
} catch (error) {
  console.error('Operation failed:', error)
  throw new Error('Detailed user-friendly message')
}
```

## Naming

- Use descriptive, intention-revealing names
- Boolean variables start with `is`, `has`, `should`
- Functions describe their action: `calculateTotal`, `fetchUser`
- No abbreviations unless universally understood

## Code Quality Checklist

Before marking work complete:
- [ ] Code is readable and well-named
- [ ] Functions are small (<50 lines)
- [ ] Files are focused (<800 lines)
- [ ] No deep nesting (>4 levels)
- [ ] Proper error handling
- [ ] No console.log statements left in
- [ ] No hardcoded values
- [ ] Immutable patterns used throughout
