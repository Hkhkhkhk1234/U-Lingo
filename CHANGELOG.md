# Changelog

Updated only at release. Each entry lists the CRs included in that version.

## 1.1.0 (baseline BL-1)

- CR-01 (corrective): the streak compares calendar dates instead of 24-hour periods. PR #17.
- CR-02 (adaptive, simulated): labelled placeholder for reading the chatbot model from `.env`; `OPENROUTER_MODEL` added to `.env.example`. The hard-coded model is still used. PR #18.
- CR-03 (perfective): text-to-speech keeps up to 50 successful audio clips in memory. PR #19.
- CR-04 (preventive): the broken template test is replaced with a `WelcomePage` smoke test. PR #16.

## 1.0.0 (baseline BL-0-v1.0.0)

- Original U-Lingo application, before CR-01 to CR-04.
