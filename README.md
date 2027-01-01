# Project Nebula

Secure, client-side password and PIN generator built with zero external dependencies.

**Live demo:** https://ryanbarlock-lab.github.io/project-nebula/

## Security & Design

- **Web Crypto API with rejection sampling:** Uses `crypto.getRandomValues()` with rejection sampling (`secureRandomIndex()`) to avoid modulo bias instead of `Math.random()`.
- **Local execution:** Runs entirely in the browser—no analytics, external scripts, CDNs, or data transmission.
- **Minimalist controls:** Supports **Password** (8–64 chars) and **PIN** (4–12 digits) modes with Copy, Start Over, and Finish (clears the session view).

## Local PowerShell Companion

If `ProjectNebula.ps1` is included in your clone, it mirrors the same cryptographic approach using `[System.Security.Cryptography.RandomNumberGenerator]` with rejection sampling:

    .\ProjectNebula.ps1 -Mode Password -Length 20 -Copy
    .\ProjectNebula.ps1 -Mode Pin -Length 6
    .\ProjectNebula.ps1 -Interactive
