---
name: ultimate-hunter
description: >-
  Master orchestrator covering ALL skills — bug bounty, web security, API testing,
  mobile pentest, AD/cloud, blockchain, reverse engineering, credential attack,
  report writing, recon, exploit dev, and standard dev workflows. Routes any task
  to the correct specialized skill. Use FIRST when unsure where to start. Covers
  150+ skill files across hack-skills, bug-bounty, standard, trailofbits, ai-agent, etc.
  中文触发词：终极猎手、全技能、大师路由、全部技能
---

# ULTIMATE HUNTER — Master Skill Router

## Usage

1. Tell me what you want to do
2. I load the right specialized skill
3. You get expert instructions without token waste

---

## TASK → SKILL MAP

### 🔍 RECON & INFORMATION GATHERING
| Task | Skill to Load |
|---|---|
| Start recon on new target (subdomain, URL, JS, tech) | `recon-for-sec` or `web2-recon` |
| Full recon methodology + asset discovery + fingerprinting | `recon-and-methodology` |
| API discovery, OpenAPI specs, hidden endpoints | `api-recon-and-docs` |
| Subdomain takeover check | `subdomain-takeover` |
| Exposed .git/.svn/.env/backup files | `insecure-source-code-management` |
| Domain intelligence, crt.sh, passive DNS | Via CVE tools |
| URL crawling / wayback machine | `web2-recon` |

### 🌐 WEB VULNERABILITY HUNTING
| Task | Skill to Load |
|---|---|
| XSS (reflected/stored/DOM) | `xss-cross-site-scripting` |
| SQL injection / NoSQL injection | `sqli-sql-injection` / `nosql-injection` |
| SSRF + cloud metadata | `ssrf-server-side-request-forgery` |
| SSTI (Jinja2, Twig, Freemarker, etc.) | `ssti-server-side-template-injection` |
| XXE / XML injection | `xxe-xml-external-entity` |
| Command injection | `cmdi-command-injection` |
| IDOR / BOLA / BFLA | `idor-broken-object-authorization` |
| Path traversal / LFI | `path-traversal-lfi` |
| File upload bypass | `upload-insecure-files` |
| Race conditions / TOCTOU | `race-condition` |
| Business logic flaws | `business-logic-vulnerabilities` |
| CRLF injection | `crlf-injection` |
| Open redirect | `open-redirect` |
| Clickjacking | `clickjacking` |
| CSV formula injection | `csv-formula-injection` |
| Web cache deception / poisoning | `web-cache-deception` |
| CSP bypass (advanced) | `csp-bypass-advanced` |
| Dangling markup injection | `dangling-markup-injection` |
| HTTP parameter pollution | `http-parameter-pollution` |
| Insecure deserialization (Java, PHP, Python) | `deserialization-insecure` |
| Prototype pollution (JS) | `prototype-pollution` / `prototype-pollution-advanced` |
| WebSocket security / CSWSH | `websocket-security` |
| DNS rebinding | `dns-rebinding-attacks` |
| Expression language injection (EL, SpEL, OGNL) | `expression-language-injection` |
| JNDI injection | `jndi-injection` |
| XSLT injection | `xslt-injection` |
| HTTP/2 specific attacks | `http2-specific-attacks` |
| PHP type juggling | `type-juggling` |
| Ghost Bits / Cast Attack (Java) | `ghost-bits-cast-attack` |
| 401/403 bypass techniques | `401-403-bypass-techniques` |
| WAF bypass techniques | `waf-bypass-techniques` |
| Email header injection / SMTP abuse | `email-header-injection` |
| Dependency confusion | `dependency-confusion` |
| Request smuggling (CL.TE, TE.CL, H2.CL) | `request-smuggling` |
| LLM prompt injection / AI security | `llm-prompt-injection` |
| AI/ML security (model attacks, pickle) | `ai-ml-security` |

### 🔐 AUTH & SESSION SECURITY
| Task | Skill to Load |
|---|---|
| Authentication bypass (login, reset, MFA) | `authbypass-authentication-flaws` |
| JWT attacks (alg confusion, kid, etc.) | `jwt-oauth-token-attacks` |
| OAuth / OIDC misconfiguration | `oauth-oidc-misconfiguration` |
| SAML assertion attacks | `saml-sso-assertion-attacks` |
| Host header injection / password reset poison | `http-host-header-attacks` |
| CORS misconfiguration | `cors-cross-origin-misconfiguration` |
| CSRF | `csrf-cross-site-request-forgery` |

### 🔌 API SECURITY
| Task | Skill to Load |
|---|---|
| API recon + docs discovery | `api-recon-and-docs` |
| API auth / JWT abuse | `api-auth-and-jwt-abuse` |
| API authorization / BOLA | `api-authorization-and-bola` |
| GraphQL introspection + abuse | `graphql-and-hidden-parameters` |
| Hidden parameters fuzzing | `graphql-and-hidden-parameters` |

### 📱 MOBILE SECURITY
| Task | Skill to Load |
|---|---|
| Android pentesting (Frida, SSL pinning, tapjacking) | `android-pentesting-tricks` |
| iOS pentesting (keychain, URL schemes, Frida) | `ios-pentesting-tricks` |
| Mobile SSL pinning bypass (all frameworks) | `mobile-ssl-pinning-bypass` |
| Firebase APK scanner | `firebase-apk-scanner` |

### ☁️ INFRASTRUCTURE & CLOUD
| Task | Skill to Load |
|---|---|
| Container escape (Docker, LXC, K8s) | `container-escape-techniques` |
| Kubernetes pentesting | `kubernetes-pentesting` |
| Unauthorized access (Redis, Rsync, etc.) | `unauthorized-access-common-services` |
| Network protocol attacks (ARP, DNS, DHCP) | `network-protocol-attacks` |
| Tunneling / pivoting | `tunneling-and-pivoting` |
| Reverse shell techniques | `reverse-shell-techniques` |
| Traffic analysis / PCAP forensics | `traffic-analysis-pcap` |

### 👑 ACTIVE DIRECTORY & WINDOWS
| Task | Skill to Load |
|---|---|
| AD ACL abuse (GenericAll, DCSync, shadow creds) | `active-directory-acl-abuse` |
| AD CS abuse (ESC1-13) | `active-directory-certificate-services` |
| Kerberos attacks (AS-REP, Kerberoast, golden ticket) | `active-directory-kerberos-attacks` |
| NTLM relay + coercion | `ntlm-relay-coercion` |
| Windows privilege escalation | `windows-privilege-escalation` |
| Windows lateral movement | `windows-lateral-movement` |
| Windows AV/EDR evasion | `windows-av-evasion` |
| Linux privilege escalation | `linux-privilege-escalation` |
| Linux lateral movement | `linux-lateral-movement` |
| Linux security mechanism bypass | `linux-security-bypass` |
| macOS process injection | `macos-process-injection` |
| macOS security bypass | `macos-security-bypass` |

### 🔬 REVERSE ENGINEERING & EXPLOITATION
| Task | Skill to Load |
|---|---|
| Stack overflow / ROP | `stack-overflow-and-rop` |
| Heap exploitation (glibc, tcache) | `heap-exploitation` |
| Format string exploitation | `format-string-exploitation` |
| Arbitrary write → RCE | `arbitrary-write-to-rce` |
| Binary protection bypass (ASLR, NX, canary) | `binary-protection-bypass` |
| Anti-debugging detection / bypass | `anti-debugging-techniques` |
| Code obfuscation / deobfuscation | `code-obfuscation-deobfuscation` |
| Symbolic execution (angr, Z3) | `symbolic-execution-tools` |
| VM / bytecode reverse engineering | `vm-and-bytecode-reverse` |
| Kernel exploitation (Linux) | `kernel-exploitation` |
| Browser / V8 exploitation | `browser-exploitation-v8` |
| Memory forensics (Volatility) | `memory-forensics-volatility` |
| Sandbox escape (Python, Lua, seccomp) | `sandbox-escape-techniques` |
| Classical cipher analysis | `classical-cipher-analysis` |
| Steganography (LSB, EXIF, audio, whitespace) | `steganography-techniques` |

### 🔐 CRYPTO ATTACKS
| Task | Skill to Load |
|---|---|
| RSA attacks (weak keys, Coppersmith, LLL) | `rsa-attack-techniques` / `lattice-crypto-attacks` |
| Hash attacks (length extension, collisions) | `hash-attack-techniques` |
| Symmetric cipher attacks (padding oracle, ECB) | `symmetric-cipher-attacks` |
| Lattice-based attacks | `lattice-crypto-attacks` |
| Constant-time analysis (timing side-channels) | `constant-time-analysis` |

### 💎 BLOCKCHAIN / WEB3
| Task | Skill to Load |
|---|---|
| Smart contract audit (Solidity / EVM) | `smart-contract-vulnerabilities` or `web3-audit` |
| DeFi attack patterns (flash loan, oracle, MEV) | `defi-attack-patterns` |
| Meme coin / token rug check | `meme-coin-audit` |
| Entry point analyzer | `entry-point-analyzer` |
| Code maturity assessment | `code-maturity-assessor` |
| Token integration checker (ERC20/721 weirdness) | `token-integration-analyzer` |
| Solana vulnerability scanner | `solana-vulnerability-scanner` |
| Cosmos vulnerability scanner | `cosmos-vulnerability-scanner` |
| Substrate vulnerability scanner | `substrate-vulnerability-scanner` |
| Algorand vulnerability scanner | `algorand-vulnerability-scanner` |
| Cairo vulnerability scanner | `cairo-vulnerability-scanner` |
| TON vulnerability scanner | `ton-vulnerability-scanner` |
| Guidelines advisor | `guidelines-advisor` |
| Secure workflow guide | `secure-workflow-guide` |
| Audit prep assistant | `audit-prep-assistant` |

### 🏴 BUG BOUNTY WORKFLOW
| Task | Skill to Load |
|---|---|
| Start new hunting session / methodology | `bb-methodology` |
| Full bug bounty pipeline (recon→hunt→report) | `bug-bounty` |
| Credential attack pipeline (wordlist→OSINT→spray prep) | `credential-attack` |
| Triage validation (7-Question Gate) | `triage-validation` |
| Report writing (CVSS 3.1, impact-first) | `report-writing` |
| Bug chaining (A→B→C for higher severity) | Via `bb-methodology` |
| Security payloads / bypass tables / wordlists | `security-arsenal` |
| Web2 vuln class reference (21 classes) | `web2-vuln-classes` |
| Web2 recon pipeline | `web2-recon` |

### 📝 STATIC ANALYSIS & CODE REVIEW
| Task | Skill to Load |
|---|---|
| CodeQL scan | `codeql` |
| Semgrep scan | `semgrep` |
| Write custom Semgrep rules | `semgrep-rule-creator` |
| Parse SARIF results | `sarif-parsing` |
| C/C++ security review | `c-review` |
| Supply chain risk audit | `supply-chain-risk-auditor` |
| Security-focused PR review / differential | `differential-review` |
| Insecure defaults detection | `insecure-defaults` |
| Sharp edges / footgun API detection | `sharp-edges` |
| Spec-to-code compliance | `spec-to-code-compliance` |
| Constant-time analysis | `constant-time-analysis` |
| False positive verification | `fp-check` |
| Variant analysis (find similar bugs) | `variant-analysis` |
| Dimensional analysis (units, decimals) | `dimensional-analysis` |
| Zeroize audit (missing memory clearing) | `zeroize-audit` |
| Code maturity assessor | `code-maturity-assessor` |
| Agentic actions auditor (CI/CD AI agents) | `agentic-actions-auditor` |
| Audit context building (line-by-line) | `audit-context-building` |

### 🔬 FUZZING & TESTING
| Task | Skill to Load |
|---|---|
| AFL++ (C/C++ multi-core) | `aflpp` |
| libFuzzer (LLVM C/C++) | `libfuzzer` |
| libAFL (custom fuzzers) | `libafl` |
| Atheris (Python) | `atheris` |
| cargo-fuzz (Rust) | `cargo-fuzz` |
| Ruzzy (Ruby) | `ruzzy` |
| OSS-Fuzz setup | `ossfuzz` |
| Harness writing | `harness-writing` |
| Coverage analysis | `coverage-analysis` |
| Fuzzing dictionary | `fuzzing-dictionary` |
| Fuzzing obstacles (checksums, global state) | `fuzzing-obstacles` |
| AddressSanitizer | `address-sanitizer` |
| Constant-time testing | `constant-time-testing` |
| Wycheproof test vectors | `wycheproof` |
| Property-based testing | `property-based-testing` |
| Mutation testing | `mutation-testing` |

### 🏗️ CODE GRAPH / TRAILMARK
| Task | Skill to Load |
|---|---|
| Build source code graph | `trailmark` |
| Structural analysis (hotspots, taint, blast radius) | `trailmark-structural` |
| Quick summary | `trailmark-summary` |
| Diagramming code (Mermaid) | `diagramming-code` |
| Graph evolution (compare commits) | `graph-evolution` |
| Crypto protocol diagram | `crypto-protocol-diagram` |
| Mermaid → ProVerif | `mermaid-to-proverif` |
| Audit augmentation (SARIF overlay) | `audit-augmentation` |
| Vector forge (crypto test vectors) | `vector-forge` |
| Genotoxic (mutation triage) | `genotoxic` |

### 📋 DEVELOPMENT STANDARDS
| Task | Skill to Load |
|---|---|
| Common security standards | `common-security-standards` |
| Common security audit | `common-security-audit` |
| OWASP review (web/API/mobile) | `common-owasp` |
| Common pentest methodology | `common-pentest-methodology` |
| Code review | `common-code-review` |
| Best practices / clean code | `common-best-practices` |
| TDD (red-green-refactor) | `common-tdd` |
| System design | `common-system-design` |
| Observability (logging, tracing, metrics) | `common-observability` |
| Error handling | `common-error-handling` |
| Git collaboration | `common-git-collaboration` |
| API design | `common-api-design` |
| Accessibility (WCAG 2.2 AA) | `common-accessibility` |
| UI design | `common-ui-design` |
| Documentation | `common-documentation` |
| Performance engineering | `common-performance-engineering` |
| LLM security (OWASP LLM Top 10) | `common-llm-security` |
| Debugging (scientific method) | `common-debugging` |
| DAST tooling (ZAP, nuclei, sqlmap) | `common-dast-tooling` |
| Exploit verification | `common-exploit-verification` |
| Architecture diagramming (C4, Mermaid) | `common-architecture-diagramming` |
| Architecture audit | `common-architecture-audit` |

### 🎨 FRAMEWORK-SPECIFIC
| Task | Skill to Load |
|---|---|
| Next.js (App Router, RSC, server actions) | Load from `nextjs-` skills |
| React / React Native | Load from `react-` / `react-native-` skills |
| NestJS | Load from `nestjs-` skills |
| Angular | Load from `angular-` skills |
| Laravel | Load from `laravel-` skills |
| Flutter / Dart | Load from `flutter-` / `dart-` skills |
| Android (Jetpack Compose, Hilt, Room) | Load from `android-` skills |
| iOS / Swift / SwiftUI | Load from `ios-` / `swift-` skills |
| Spring Boot | Load from `spring-boot-` skills |
| Go | Load from `golang-` skills |
| Java / Kotlin | Load from `java-` / `kotlin-` skills |
| PHP | Load from `php-` skills |
| TypeScript / JavaScript | Load from `typescript-` / `javascript-` skills |
| WordPress | Load from `wp-` / `wordpress-router` skills |
| Database (PostgreSQL, MongoDB, Redis) | Load from `database-` skills |

### ⚙️ AI AGENTS & WORKFLOW
| Task | Skill to Load |
|---|---|
| Plan new project (greenfield) | `greenfield` |
| Codebase intelligence / Q&A | `codebase-intel` |
| Deploy checklist | `deploy-checklist` |
| Module audit agent | `module-audit-agent` |
| Onboard dev agent | `onboard-dev-agent` |
| PR review agent | `pr-review-agent` |
| PR review fix engine | `pr-review` |
| Standards kit enforcement | `standards-kit` |
| Brownfield drift detection | `brownfield-drift` |
| Git workflow (branch, commit, PR) | `wednesday-git` |
| Caveman mode (compressed output) | `caveman` |
| Caveman commit | `caveman-commit` |
| Caveman review | `caveman-review` |
| Caveman compress | `caveman-compress` |

### 🎨 STITCH (UI DESIGN)
| Task | Skill to Load |
|---|---|
| Any Stitch design task | `stitch-orchestrator` |
| Generate screens, iterate, convert code | All `stitch-*` skills |

### 📊 QUALITY ENGINEERING
| Task | Skill to Load |
|---|---|
| Appium mobile testing | `quality-engineering-appium-mcp` |
| Playwright CLI | `quality-engineering-playwright-cli` |
| Business analysis | `quality-engineering-business-analysis` |
| Jira integration | `quality-engineering-jira-integration` |
| QA / test case writing | `quality-engineering-quality-assurance` |
| Zephyr coverage analysis | `quality-engineering-zephyr-coverage-analysis` |
| Zephyr test generation | `quality-engineering-zephyr-test-generation` |

### 🧰 SPECIALIST AGENTS
| Task | Skill to Load |
|---|---|
| AC verifier | `specialist-ac-verifier` |
| Architecture guard | `specialist-architecture-guard` |
| ASPM correlator | `specialist-aspm-correlator` |
| Codebase scout | `specialist-codebase-scout` |
| Confluence searcher | `specialist-confluence-searcher` |
| Integration test generator | `specialist-integration-test-generator` |
| Jira analyst | `specialist-jira-analyst` |
| Logic hacker (RBAC, race, fuzzing) | `specialist-logic-hacker` |
| Mobile reverser | `specialist-mobile-reverser` |
| PR commenter batch | `specialist-pr-commenter-batch` |
| PR reviewer | `specialist-pr-reviewer` |
| Security reviewer (OWASP) | `specialist-security-reviewer` |
| TC creator (Zephyr) | `specialist-tc-creator` |
| TDD implementer | `specialist-tdd-implementer` |
| Test gap finder | `specialist-test-gap-finder` |
| Zephyr scanner | `specialist-zephyr-scanner` |

### 🤖 AI AGENT FRAMEWORKS
| Task | Skill to Load |
|---|---|
| CrewAI — multi-agent orchestration (agents, tasks, crews, flows) | `ultimate-hunter/crewai-workflow` |
| OpenHands — autonomous coding agents (SDK, CLI, Docker sandbox) | `ultimate-hunter/openhands-workflow` |
| KISS AI — minimalist agent framework, KISS Sorcar coding assistant, evolutionary code optimization | `ultimate-hunter/kiss-workflow` |

### 🪟 OTHER / MISC
| Task | Skill to Load |
|---|---|
| Devcontainer setup | `devcontainer-setup` |
| Second opinion (Codex/Gemini review) | `second-opinion` |
| Let fate decide (tarot for ambiguous) | `let-fate-decide` |
| Ask questions if underspecified | `ask-questions-if-underspecified` |
| Culture index interpretation | `interpreting-culture-index` |
| Session retrospective | `common-session-retrospective` |
| Learning log (mistake tracking) | `common-learning-log` |
| Burp Suite project parser | `burpsuite-project-parser` |
| GH CLI (authenticated workflows) | `gh-cli` |
| Git cleanup | `git-cleanup` |
| Store changelog (App Store / Play Store) | `common-store-changelog` |
| Context optimization | `common-context-optimization` |
| Product requirements | `common-product-requirements` |
| Software requirements | `common-software-requirements` |
| Business requirements | `common-business-requirements` |
| Feedback reporter | `common-feedback-reporter` |
| Telemetry tracking | `common-telemetry` |
| Skill creator | `common-skill-creator` |
| Workflow writing | `common-workflow-writing` |
| Skill improver | `skill-improver` |
| Designing workflow skills | `designing-workflow-skills` |
| YARA rule authoring | `yara-rule-authoring` |
| Debug Buttercup (CRS) | `debug-buttercup` |
| Chrome MCP troubleshooting | `chrome-mcp-troubleshooting` |
| Audit prep assistant | `audit-prep-assistant` |
| Modern Python (uv, ruff) | `modern-python` |
| Seatbelt sandboxer | `seatbelt-sandboxer` |
| DWARF expert | `dwarf-expert` |
| Firebase APK scanner | `firebase-apk-scanner` |

---

## Quick Decision Flow

```
Apa yang lo mau lakuin?
│
├─ Recon / Asset discovery ────→ web2-recon / recon-for-sec
├─ Web vuln hunting ───────────→ hack (router) → specific vuln skill
├─ API testing ────────────────→ api-sec → bola/auth/graphql
├─ Auth testing ───────────────→ authbypass/jwt/oauth/saml
├─ Mobile pentest ──────────────→ android-pentesting / ios-pentesting
├─ AD / Windows ────────────────→ active-directory-* / windows-*
├─ Cloud / infra ───────────────→ container-escape / kubernetes
├─ Reverse / exploit ───────────→ stack-overflow / heap / format-string
├─ Crypto attacks ──────────────→ rsa-attack / symmetric-cipher / hash
├─ Web3 / smart contract ───────→ web3-audit / meme-coin-audit
├─ Fuzzing ─────────────────────→ aflpp / libfuzzer / atheris / cargo-fuzz
├─ Bug bounty workflow ─────────→ bb-methodology / bug-bounty
├─ Report writing ──────────────→ report-writing / triage-validation
├─ Code review / audit ─────────→ codeql / semgrep / c-review
├─ Code graph analysis ─────────→ trailmark / diagramming-code
├─ Framework dev ───────────────→ nextjs-* / react-* / nestjs-* / flutter-*
├─ Quality engineering ─────────→ appium-mcp / playwright-cli / zephyr-*
├─ Stitch UI design ────────────→ stitch-orchestrator
└─ Not sure? ───────────────────→ Just tell me what target/feature!
```
