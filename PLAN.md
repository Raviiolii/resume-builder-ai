# AI Resume Maker — Full Platform Plan

## Goal
Build a resumax.ai-style platform: AI resume builder + job search copilot.

## Architecture

```
Frontend (static SPA with multiple views)
├── Landing page (hero, features, pricing, FAQ)
├── Auth (login/signup — simple)
├── Dashboard (resume list, scores, job matches)
├── Resume Editor (multi-step form + live preview)
├── Job Search / Matching
├── Cover Letter Generator
└── Interview Prep

Backend (FastAPI — already exists, needs expansion)
├── Resume CRUD + scoring (done)
├── User auth (simple)
├── Job matching API
├── Cover letter generation
├── AI agent integration (Hermes/ecosystem)
└── Payment (future)

AI Layer (ecosystem agents)
├── Hermes — general AI assistance
├── Scout — research / job search
├── Builder — code assistance
└── Future "Atlas" agent — resume tailoring copilot
```

## Phase 1 — Foundation (current)
- [x] Backend CRUD + scoring engine
- [x] Basic resume form
- [ ] Professional landing page
- [ ] Resume dashboard with scores
- [ ] Live preview improvements

## Phase 2 — Full Resume Builder
- [ ] Multi-template system
- [ ] PDF export
- [ ] ATS score with detailed breakdown
- [ ] AI suggestions from Hermes
- [ ] Cover letter generator

## Phase 3 — Job Search
- [ ] Job listing integration
- [ ] Resume-to-job matching
- [ ] Tailored resume per job

## Phase 4 — Polish
- [ ] User accounts
- [ ] Payment (future)
- [ ] Mobile app
