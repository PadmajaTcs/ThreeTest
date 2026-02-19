# WHO BMS DevOps Repository

**Always reference these instructions first and fallback to search or bash commands only when you encounter unexpected information that does not match the info here.**

This repository contains WHO's Business Management System (BMS) integration components including MuleSoft API projects, Workday Studio integrations, and automated testing frameworks.

**IMPORTANT: Active development work should only be performed in the following folders:**
- `API/API-Tests/` - Playwright API testing suite 
- `.github/actions/code-check/` - XML validation utilities

Other folders in the repository are maintained separately and should not be modified as part of regular development work.

## Clean Code — Patterns & Anti-Patterns (LLM Coding Assistant Guidelines)

> Based on *Clean Code* by Robert C. Martin (summarized). Use this as a checklist when proposing or reviewing code.

---

### ✅ Core Principles (Patterns)

- **Expressive naming**
  - Use intention-revealing, precise names (`elapsedMs`, not `d`).
  - Use pronounceable, searchable names; avoid encodings/Hungarian notation.
  - Prefer domain terms over abbreviations; keep consistent vocabulary.

- **Small, focused functions**
  - Functions do one thing; extract until it’s obviously one thing.
  - Keep functions short (a few lines to ~10–20 lines); reduce branching.
  - Use descriptive function names; prefer verbs for actions.

- **Clear, linear flow**
  - One level of abstraction per function; avoid mixed abstraction.
  - Prefer polymorphism/strategy over `switch`/`if` chains across types.
  - Keep happy path prominent; handle errors separately.

- **Meaningful comments (as last resort)**
  - Explain *why*, not *what*; record rationale, assumptions, warnings.
  - Use TODOs sparingly with owner + context.
  - Prefer self-documenting code over explanatory comments.

- **Consistent formatting**
  - Enforce a standard style (linters/formatters).
  - Keep file/class/function ordering consistent (public → protected → private).
  - Vertical density communicates relatedness; group by high cohesion.

- **Objects and data structures**
  - Hide implementation; expose behavior via methods, not fields.
  - Tell, don’t ask: push logic into the object that owns the data.
  - Prefer immutability for value objects; minimize shared mutable state.

- **Error handling**
  - Use exceptions, not error codes; create precise exception types.
  - Fail fast; validate at boundaries; keep try/catch blocks small.
  - Provide context in error messages; don’t swallow exceptions.

- **Boundaries & APIs**
  - Isolate third-party libraries behind your interfaces.
  - Write adapter/wrapper to keep the rest of the code stable.
  - Cover boundary behavior with focused tests.

- **Unit tests (Clean Tests)**
  - Tests are first-class code: readable, fast, deterministic, isolated.
  - Use AAA (Arrange-Act-Assert); 1 assertion concept per test.
  - Tests document behavior; keep them free of logic/duplication.

- **DRY and duplication management**
  - Extract common behavior; prefer composition over inheritance.
  - Keep single source of truth for constants and domain rules.

- **Cohesion & coupling**
  - High cohesion within modules; low coupling between modules.
  - Classes small and focused on a single responsibility.

- **Concurrency hygiene**
  - Separate concurrency concerns from business logic.
  - Minimize shared state; prefer immutability/message passing.
  - Use clear ownership, timeouts, and robust cancellation.

- **System design (emergent design)**
  - Simple design rules: passes tests, reveals intent, no duplication, minimal classes/methods.
  - Incrementally refactor as understanding improves.

---

### ❌ Code Smells & Anti-Patterns (Avoid)

- **Long things** — long functions, long parameter lists, long classes/files.
- **Mixed abstraction** — high-level policy mixed with low-level detail in the same scope.
- **Flag arguments / boolean parameters** — they create multiple functions in one.
- **Switch/if-else type codes** — repeated branching on type/state → use polymorphism/strategy.
- **Inappropriate intimacy** — excessive knowledge between modules; violates encapsulation.
- **Temporal coupling** — call order dependencies not expressed by the API.
- **Hidden side effects** — query-like functions that mutate state (or vice versa).
- **Magic numbers/strings** — unnamed constants; use well-named constants/enums.
- **Comment as deodorant** — comments masking bad code; refactor instead.
- **Dead code** — unused variables/methods/feature flags; delete ruthlessly.
- **Duplicated code** — copy-paste logic; extract and reuse.
- **Primitive obsession** — raw primitives for domain concepts; create value objects.
- **Excessive getters/setters** — anemic domain model; push behavior into objects.
- **Exception misuse** — error codes, swallowed exceptions, generic catch-alls.
- **Inconsistent naming & style** — mixed conventions, misleading names/abbreviations.
- **Over-mocking / brittle tests** — tests tied to implementation details.
- **Global state / singletons** — hidden couplings; prefer DI and clear scopes.
- **Concurrency hazards** — races, non-idempotent retries, shared mutable state.
- **Speculative generality** — YAGNI violations: abstractions “just in case.”

---

### Checklists for the LLM

#### Function Review (before proposing code)
- [ ] Does the function do exactly one thing at one abstraction level?
- [ ] Is the name intention-revealing and verb-based?
- [ ] Are parameters ≤ 3 and conceptually cohesive? (Else, make a parameter object.)
- [ ] Are side effects explicit (in name/docs) or eliminated?
- [ ] Are errors handled with specific exceptions and clear messages?

#### Class/Module Review
- [ ] Single clear responsibility; high cohesion of methods/fields.
- [ ] No public fields; minimal surface area; invariants enforced.
- [ ] No duplication across classes; composition > inheritance when feasible.
- [ ] External libs isolated behind interfaces/adapters.

#### Test Review
- [ ] Tests read like documentation (AAA), 1 behavior per test.
- [ ] No logic in tests (loops/conditionals minimized).
- [ ] Deterministic, fast, and independent (no order dependence).
- [ ] Failing tests provide clear, actionable messages.

#### Concurrency Review
- [ ] Shared state minimized; immutability preferred.
- [ ] Ownership and lifetimes explicit; timeouts/cancellation covered.
- [ ] Idempotency and retry behavior verified; race conditions considered.

---

### Refactoring Playbook (LLM Actions)

- **Extract Function / Variable / Class**
- **Replace Conditional with Polymorphism**
- **Introduce Parameter Object** (when ≥3 related params)
- **Encapsulate Collection** (no external mutation)
- **Replace Magic Number with Named Constant**
- **Inline Temp** (when name adds no value)
- **Remove Dead Code**
- **Decompose Conditional** (guard clauses; early returns)
- **Separate Query from Modifier**
- **Introduce Assertion** (enforce invariants)
- **Wrap Third-Party API** (adapter boundary)

---

### Error Handling Rules (LLM Defaults)

- Throw/propagate **specific exceptions** with context (operation, inputs, id).
- **Do not** return `null`/sentinel codes for errors; avoid `null` returns in general.
- Keep `try/catch` **narrow**; handle once, near the boundary.
- Log at the boundary; not in low-level pure functions.

---

### Naming Rules (LLM Defaults)

- Variables: *nouns*; functions: *verbs*; classes: *nouns*; booleans: *predicates* (`isEmpty`).
- Avoid noise words (`Data`, `Info`, `Manager`) unless they differentiate meaning.
- Consistent tense and domain terminology; no abbreviations unless ubiquitous (`id`, `url`).

---

### “Clean Code” Prompts (Self-Check)

- “What’s the **one thing** this function does?”
- “What **domain concept** can replace these primitives?”
- “Where is the **right home** for this behavior (Tell, don’t ask)?”
- “Can I **delete** this without changing behavior?” (duplication/dead code)
- “What coupling/cohesion tradeoff am I making—and is it worth it?”
- “Does this design **survive change** in the top 3 likely scenarios?”

---

### Quick Anti-Pattern Map → Fix

- Long function → *Extract functions*, raise abstraction.
- Boolean/flag param → *Split into two functions* or use strategy.
- Repeated `switch` on type → *Polymorphism* or lookup table.
- Many related params → *Parameter object* / *value object*.
- Getter/Setter everywhere → *Encapsulate behavior* in the object.
- Error codes/nulls → *Exceptions* / *Option/Result types*.
- Magic constants → *Named constants/enums*.
- Copy-paste tests → *Helper builders* that keep tests readable.

---

### TypeScript Examples — Bad vs Good

#### 1) Flag Parameters & Mixed Abstractions

**Bad**
```ts
function processInvoice(d: string, save: boolean): number | null {
  const data = JSON.parse(d);
  if (!data.id || !data.total) return null;
  if (save) {
    localStorage.setItem(`inv_${data.id}`, JSON.stringify(data));
  }
  return data.total;
}
```

**Good**
```ts
type Invoice = Readonly<{ id: string; total: number }>;

class InvoiceParseError extends Error {
  constructor(public readonly raw: string, message = "Invalid invoice JSON") { super(message); }
}

export function parseInvoice(json: string): Invoice {
  let obj: unknown;
  try {
    obj = JSON.parse(json);
  } catch {
    throw new InvoiceParseError(json, "Malformed JSON");
  }
  const { id, total } = obj as Record<string, unknown>;
  if (typeof id !== "string" || typeof total !== "number") {
    throw new InvoiceParseError(json, "Missing or invalid fields");
  }
  return { id, total };
}

export interface InvoiceStore { save(invoice: Invoice): void }

export function saveInvoice(store: InvoiceStore, invoice: Invoice): void {
  store.save(invoice);
}
```

---

#### 2) Magic Numbers & Hidden Side Effects

**Bad**
```ts
let lastPing = Date.now();

export function isExpired(ts: number): boolean {
  lastPing = Date.now();
  return Date.now() - ts > 86400000;
}
```

**Good**
```ts
export const MS_PER_DAY = 24 * 60 * 60 * 1000 as const;

export function isExpired(sinceEpochMs: number, now = Date.now()): boolean {
  return now - sinceEpochMs > MS_PER_DAY;
}
```

---

#### 3) Tell, Don’t Ask (Encapsulation)

**Bad**
```ts
type User = { first: string; last: string; status: "active" | "suspended" };

function canLogin(u: User): boolean {
  return u.status === "active" && u.first.length > 0 && u.last.length > 0;
}
```

**Good**
```ts
class User {
  constructor(
    private readonly first: string,
    private readonly last: string,
    private status: "active" | "suspended"
  ) {}

  activate() { this.status = "active"; }
  suspend() { this.status = "suspended"; }

  canLogin(): boolean {
    return this.status === "active" && this.first !== "" && this.last !== "";
  }
}

const allowed = user.canLogin();
```

---

#### 4) Error Handling — Specific Exceptions & Narrow try/catch

**Bad**
```ts
function readConfig(path: string): any | null {
  try {
    const text = (globalThis as any).__fsRead(path);
    return JSON.parse(text);
  } catch (e) {
    console.error("config failed", e);
    return null;
  }
}
```

**Good**
```ts
class ConfigReadError extends Error {
  constructor(public readonly path: string, cause?: unknown) {
    super(`Failed to read config at ${path}`);
    this.cause = cause as any;
  }
}
class ConfigParseError extends Error {
  constructor(public readonly path: string, cause?: unknown) {
    super(`Invalid JSON in config at ${path}`);
    this.cause = cause as any;
  }
}

function readText(path: string): string {
  try {
    return (globalThis as any).__fsRead(path);
  } catch (e) {
    throw new ConfigReadError(path, e);
  }
}

export function loadConfig(path: string): Record<string, unknown> {
  const text = readText(path);
  try {
    return JSON.parse(text);
  } catch (e) {
    throw new ConfigParseError(path, e);
  }
}
```

---

#### 5) Parameter Object & Cohesion

**Bad**
```ts
function scheduleEmail(to: string, subject: string, body: string, delayMs: number, retries: number) {
  // ...
}
```

**Good**
```ts
type EmailJob = Readonly<{
  to: string;
  subject: string;
  body: string;
  delayMs: number;
  retries: number;
}>;

function scheduleEmail(job: EmailJob) {
  // cohesive, easier to extend/test
}
```

---

#### 6) Separate Query from Modifier

**Bad**
```ts
function getNextIdAndIncrement(counter: { value: number }): number {
  return ++counter.value;
}
```

**Good**
```ts
function peekNextId(counter: { value: number }): number {
  return counter.value + 1;
}
function advance(counter: { value: number }): void {
  counter.value += 1;
}
```

---

#### 7) Replace Conditional with Polymorphism

**Bad**
```ts
type Shape = { kind: "circle"; r: number } | { kind: "rect"; w: number; h: number };

function area(s: Shape): number {
  if (s.kind === "circle") return Math.PI * s.r * s.r;
  if (s.kind === "rect") return s.w * s.h;
  throw new Error("unknown shape");
}
```

**Good (OO)**
```ts
interface Shape { area(): number; }

class Circle implements Shape {
  constructor(private readonly r: number) {}
  area(): number { return Math.PI * this.r * this.r; }
}

class Rect implements Shape {
  constructor(private readonly w: number, private readonly h: number) {}
  area(): number { return this.w * this.h; }
}
```

**Good (FP with lookup)**
```ts
type Circle = { kind: "circle"; r: number };
type Rect = { kind: "rect"; w: number; h: number };
type Shape = Circle | Rect;

const areaFns: Record<Shape["kind"], (s: any) => number> = {
  circle: (s: Circle) => Math.PI * s.r * s.r,
  rect:   (s: Rect)   => s.w * s.h,
};

const area = (s: Shape) => areaFns[s.kind](s as any);
```

---

#### 8) Immutability & Pure Helpers

**Bad**
```ts
function applyDiscount(cart: { total: number }, pct: number) {
  cart.total = cart.total - cart.total * pct;
}
```

**Good**
```ts
type Cart = Readonly<{ total: number }>;

function withDiscount(cart: Cart, pct: number): Cart {
  return { total: cart.total * (1 - pct) };
}
```

---

#### 9) Tests that Document Behavior (AAA)

**Bad**
```ts
test("formats price", () => {
  const p = Math.round((1000 / 3) * 100) / 100;
  expect(formatPrice(333.33)).toBe(`$${p}`);
});
```

**Good**
```ts
test("formats price to two decimals with currency", () => {
  const input = 333.33;
  const out = formatPrice(input);
  expect(out).toBe("$333.33");
});
```

---

#### Final Rule
> If the code isn’t **obvious to a careful reader**, refactor until it is—*then* comment only the why.


## Working Effectively

### Repository Bootstrap and Dependencies
- Install root level dependencies for code validation:
  - `cd /path/to/repo`
  - `npm install` -- takes 2 minutes. NEVER CANCEL. Set timeout to 5+ minutes.

- Install API-Tests dependencies for testing:
  - `cd API/API-Tests`
  - `npm install` -- takes 1-2 minutes. NEVER CANCEL. Set timeout to 5+ minutes.

### Core Validation Commands
- Run XML code validation across entire repository:
  - `npm run codecheck` -- takes 30-60 seconds. NEVER CANCEL. Set timeout to 5+ minutes.
  - This scans all XML files for MuleSoft architectural compliance
  - Validation errors are expected and should be addressed per the output guidance

- Run unit tests for XML validator:
  - `cd .github/actions/code-check`
  - `mkdir -p tests/test-results` 
  - `npm test` -- takes 1-2 seconds

- Format and lint API Tests:
  - `cd API/API-Tests`
  - `npm run format` -- takes 30 seconds. Runs prettier and eslint fix.

- TypeScript compilation check for API Tests:
  - `cd API/API-Tests`
  - `npx tsc playwright.config.ts --noEmit` -- takes 5 seconds

## Validation

### CRITICAL Build and Test Timing
- **NEVER CANCEL** any build or install commands
- Root `npm install`: 2-5 minutes - wait for completion
- API-Tests `npm install`: 1-3 minutes - wait for completion
- Code validation scan: 30-60 seconds for full repository
- Always set timeouts to 5+ minutes for any npm/node commands

### Manual Validation Requirements
- After making changes to XML files, always run `npm run codecheck` to validate compliance
- After making changes to API tests, always run `npm run format` to ensure code style
- Always run TypeScript compilation check with `npx tsc playwright.config.ts --noEmit`
- **NEVER** run actual API tests without proper environment variables - they will fail

### Required Environment Variables for API Testing
API tests require these environment variables (see API/API-Tests/.env.example):
- CLIENT_SECRET, CLIENT_ID, API_URL, API_VERSION
- AZURE_CLIENT_SECRET, AZURE_CLIENT_ID, AZURE_TOKEN
- PROXY_CLIENT_SECRET, PROXY_CLIENT_ID
- MULESOFT_USERNAME, MULESOFT_PASSWORD

**Do not attempt to run actual API tests without these credentials**

### Comprehensive Test Validation Scenarios
- **Code Validation**: Run `npm run codecheck` and address any validation errors shown in output
- **API Tests Linting**: Run `cd API/API-Tests && npm run format` and verify no errors
- **TypeScript Compilation**: Run `cd API/API-Tests && npx tsc playwright.config.ts --noEmit` and verify no errors
- **Unit Tests**: Run XML validator unit tests and verify all pass

## Key Repository Components

### API/API-Tests - Playwright API Testing Suite
- **Tech Stack**: TypeScript, Playwright, Node.js 20
- **Structure**: Tests organized by API type (eapi-bms-proxy-hq, papi-bms-core-hq, sapi-workday-core-hq, etc.)
- **Environments**: dev, sit, uat, prod with different base URLs
- **Performance Testing**: K6, Prometheus, Grafana setup in Performance-Tests/
- **Key Commands**:
  - `npm run test.api.dev.v3` - Run API tests against dev environment (requires credentials)
  - `npm run test.ui` - Run tests in UI mode (requires credentials)
  - `npm run format` - Format code and fix linting issues

### Workday Integration Projects  
- **Location**: `/Workday/` directory
- **Tech Stack**: Java-based Workday Studio integrations
- **Structure**: Each INT* folder is a separate integration project
- **Build**: These are Workday Studio projects - no Maven/Gradle build system
- **Common Projects**: INT316_Automatic_Time_Block_Entry, INT239_UNDP_Payment_Studio_Integration_with_all_Layouts, etc.
- **Do not attempt to build** - these require Workday Studio IDE

### Root Level Code Validation
- **Purpose**: XML validation utilities for MuleSoft projects
- **Tech Stack**: Node.js with Jest for testing
- **Key Validation Checks**:
  - HTTP streaming configuration validation
  - Date validation in XML files
  - Correlation ID validation
  - Request/response validation
- **Output**: CSV/XLSX reports in `.github/actions/output/`

### GitHub Actions Workflows
- **api-tests-validation.yml**: Validates API tests on PR (timeout: 10 minutes)
- **code-check.yml**: XML validation for PR changes  
- **unit-tests-xml.yml**: Runs unit tests for XML validator
- **pr-azure-devops-validation.yml**: Validates Azure DevOps work item references for API-Tests and code-check changes only

## Common Tasks

### Regex Best Practices

When handling HTML entity unescaping in TypeScript/JavaScript:

#### 1. Prefer `he` library for robustness
Use the [`he`](https://github.com/mathiasbynens/he) library whenever possible. Example:

```ts
import { decode } from 'he';

function unescapeHtmlEntities(value: unknown): string {
  return decode(String(value));
}
```

Why: Safely handles all HTML entities (named + numeric, decimal + hex).

#### 2. If `he` is not available, use enum + map
For small, controlled scopes, use an `enum` (or constants) and a centralized map. Example:

```ts
enum HtmlEntity {
  NEWLINE_DEC = '&#10;',
  NEWLINE_HEX = '&#xA;',
  HYPHEN = '&#45;',
  QUOTE = '&quot;'
}

const ENTITY_MAP: Record<string, string> = {
  [HtmlEntity.NEWLINE_DEC]: '\n',
  [HtmlEntity.NEWLINE_HEX]: '\n',
  [HtmlEntity.HYPHEN]: '-',
  [HtmlEntity.QUOTE]: '"'
};

function unescapeHtmlEntities(value: unknown): string {
  return String(value).replace(/&#10;|&#xA;|&#45;|&quot;/gi, m => ENTITY_MAP[m] ?? m);
}
```

Why: Self-documenting, easy to extend, avoids duplication.

#### 3. Avoid chained `.replace()` with magic strings
Bad example:

```ts
str
  .replace(/&#10;|&#xA;/g, '\n')
  .replace(/&#45;/g, '-')
  .replace(/&quot;/g, '"');
```

Why: Harder to maintain and less readable.

### ✅ Summary
- Default → Use `he.decode()`.  
- If `he` not available → Use enum + map approach.  

### Repository Structure Quick Reference
```
/
├── API/
│   ├── API-Tests/           # Playwright API testing suite
│   ├── Experience-API/      # Experience layer APIs  
│   ├── Process-API/         # Process layer APIs
│   ├── System-API/         # System layer APIs
│   └── Architecture Assets/ # Shared assets and templates
├── Workday/                # Workday Studio integration projects
├── .github/
│   ├── workflows/          # CI/CD workflows
│   └── actions/code-check/ # XML validation utilities
└── package.json           # Root validation utilities
```

### Working with API Tests
- Always work in `API/API-Tests/` directory
- Environment configuration in `runTests.ts` 
- Test files organized by API service in `tests/` directory
- Use `src/` directory for shared utilities and data
- Configuration in `playwright.config.ts`

### Working with XML Validation
- Run from repository root: `npm run codecheck`
- Results appear in console and `.github/actions/output/`
- Focus on files with validation errors shown in output
- Common issues: missing date validation, HTTP streaming configuration

### Pre-commit Checklist
- Run `npm run codecheck` if modifying XML files
- Run `cd API/API-Tests && npm run format` if modifying API tests
- Verify TypeScript compilation with `npx tsc playwright.config.ts --noEmit`
- Review GitHub Actions will run these validations on PR

### Pull Request Templates
- **API Tests Template** (`.github/PULL_REQUEST_TEMPLATE/api_tests.md`): Use for changes to `API/API-Tests/` folder - this template is maintained and used for automated testing
- **General Template** (`.github/PULL_REQUEST_TEMPLATE/general.md`): Used by developers for new features - we don't maintain or are responsible for this template

**Remember: NEVER CANCEL long-running commands. Build and install processes can take several minutes.**
