# Project Nebula

Secure, client-side password and PIN generator with zero external dependencies.

**Live demo:** https://ryanbarlock-lab.github.io/project-nebula/

- Uses the Web Crypto API with rejection sampling to avoid modulo bias.
- Runs entirely in the browser—no tracking, external scripts, or data transmission.
- Supports Password (8–64 chars) and PIN (4–12 digits) modes with Copy, Start Over, and Finish.
