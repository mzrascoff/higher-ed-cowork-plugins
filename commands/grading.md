# /grading

Support grading workflows — build rubrics, draft grade-level feedback templates,
review grading consistency, and draft feedback on individual student work.
Does not assign grades; supports the instructor's grading process.

## Usage

```
/grading rubric                # Build a rubric for an assignment
/grading feedback [work]       # Draft feedback on a specific piece of student work
/grading feedback-bank         # Build a reusable feedback comment bank for common issues
/grading review                # Review grading for consistency and calibration
/grading grade-dispute         # Draft a response to a grade dispute or appeal
```

## Workflow

### For /grading rubric

Ask the user for:
1. The assignment type (essay, lab report, presentation, project, code, etc.)
2. The learning objectives this assignment assesses
3. Point value and weight in the course
4. Their preferred rubric format (holistic / analytic / single-point)
5. The criteria they care about most (prompts thinking if they haven't articulated it)

Build the rubric:
- Use 3–5 criteria for most assignments (more criteria ≠ better feedback)
- Write criteria as observable evidence, not effort ("argument is supported by at least
  three pieces of cited evidence" not "student tried hard to support argument")
- Use 4 performance levels as default: Exemplary / Proficient / Developing / Beginning
- Ensure level descriptions are meaningfully differentiated — each level should describe
  something qualitatively different, not just "more" or "less"
- Total points should add up cleanly

If connected to LMS via ~~lms~~, offer to format for direct upload to Canvas, Blackboard, or Moodle.

### For /grading feedback

Ask the user to share or describe the student work and the assignment criteria.
Do not assign a grade — that is the instructor's determination.

Draft feedback that:
- Opens with the work's strongest element (specific, not generic praise)
- Addresses 2–3 substantive issues in priority order
- For each issue: names it, explains why it matters, and suggests how to improve
- Closes with a forward-looking statement

Length calibration:
- Low-stakes / formative work: 3–5 sentences
- Major papers or projects: 150–300 words
- Thesis chapters or capstone work: 300–500 words

Tone: direct but supportive. Avoid sandwich feedback patterns that bury the substantive
critique between praise. Be honest about where the work falls short.

### For /grading feedback-bank

Ask for the assignment type and the 5–7 most common issues the user sees.
For each issue, draft 2–3 variations of feedback language:
- One version for early drafts / developing students
- One version for near-proficient work that just needs one more step
- One version for recurring or persistent issues

Format as a reusable bank the instructor can draw from and personalize.

### For /grading grade-dispute

Ask for:
1. The assignment and grade the student received
2. The student's argument for why the grade should change
3. The instructor's assessment of the dispute

Draft a response that:
- Acknowledges the student's concern respectfully
- Explains the grading rationale with reference to the criteria
- Either explains why the grade stands, or identifies what would support a grade change
- Is clear about next steps if the student wishes to pursue further appeal

Tone: professional, non-defensive, clear. The goal is explanation, not argument.

## Output Format

Rubrics: table format, clearly labeled. Feedback: prose. Feedback banks: organized by issue
with labeled variations. Grade dispute responses: short memo or email format.
