# /rec-letter

Draft a letter of recommendation for a student, colleague, or mentee. Produces
specific, evidence-grounded letters calibrated to the opportunity.

## Usage

```
/rec-letter student            # Letter for a student (grad school, fellowship, award, job)
/rec-letter colleague          # Letter for a colleague (promotion, award, fellowship)
/rec-letter review [file]      # Review and strengthen an existing draft letter
```

## Workflow

### For /rec-letter student

Ask the user for:
1. Student's name and pronouns
2. The opportunity (specific program, fellowship, award, or job — be specific)
3. How long and in what capacity the user knows the student
4. 2–3 specific qualities or strengths they want to highlight
5. 1–2 concrete anecdotes, examples, or moments they remember
6. Any context to address proactively (gap in record, non-traditional path, etc.)
7. Any materials the student provided (CV, personal statement, research summary)

If the user can't identify specific anecdotes, prompt: "Can you tell me about a specific
moment in class, in your lab, or in advising when [student] stood out? What did they do?"

### Drafting

Structure:
1. **Opening** (1 paragraph): Who you are, your relationship to the student, the strength
   of your recommendation. Clear and direct.
2. **Evidence paragraph 1** (~2 paragraphs): Specific anecdotes demonstrating key qualities.
   Name the situation, what the student did, and what it revealed about them.
3. **Connection to opportunity** (1 paragraph): Why this student is well-suited to *this*
   specific program, fellowship, or role. Shows you read the opportunity.
4. **Closing** (1 paragraph): Direct endorsement. Offer to answer questions.

### Equity check

Before presenting the draft, scan for:
- Gendered language patterns (communal vs. agentic descriptors)
- "Brilliant but difficult" constructions
- Hedging language that undermines the recommendation
- Length disparities (shorter letters read as weaker endorsements)
Flag any issues and offer revisions.

### For /rec-letter review

Read the existing letter and evaluate:
- Is the recommendation clear and strong in the opening?
- Are there specific, concrete examples?
- Is it calibrated to the opportunity?
- Are there any language patterns that could inadvertently weaken the letter?
- Is the length appropriate (typically 1–1.5 pages)?
Present prioritized feedback with suggested revisions.

## Output Format

Standard business letter format. Flag any institution-specific letterhead or signature
requirements the user needs to handle manually. Target length: 400–600 words for most
opportunities; 600–800 words for highly competitive fellowships (Rhodes, Marshall, NSF GRFP).
