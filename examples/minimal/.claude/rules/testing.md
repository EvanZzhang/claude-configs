# Testing Rules

## Minimum Coverage: 80%

All projects must maintain at least 80% test coverage across:
- **Unit tests** - Individual functions, utilities, components
- **Integration tests** - API endpoints, database operations
- **E2E tests** - Critical user flows

## Test-Driven Development (Mandatory)

Follow the RED-GREEN-REFACTOR cycle:

1. **RED** - Write a test that describes expected behavior. Run it. It must FAIL.
2. **GREEN** - Write the minimal implementation to make the test pass. Run it. It must PASS.
3. **REFACTOR** - Clean up the code. Run tests again. They must still PASS.

## Test Structure

Use the Arrange-Act-Assert pattern:

```typescript
describe('calculateTotal', () => {
  it('should sum item prices with tax', () => {
    // Arrange
    const items = [{ price: 10 }, { price: 20 }]
    const taxRate = 0.1

    // Act
    const total = calculateTotal(items, taxRate)

    // Assert
    expect(total).toBe(33)
  })

  it('should return 0 for empty items', () => {
    const total = calculateTotal([], 0.1)
    expect(total).toBe(0)
  })
})
```

## Rules

- Write tests BEFORE implementation
- Keep tests isolated with no shared mutable state
- Test behavior, not implementation details
- Name tests clearly: "should [behavior] when [condition]"
- Fix the implementation to match tests, not the reverse
