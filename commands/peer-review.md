# /peer-review

Draft a peer review report for a journal manuscript. Produces a structured, constructive
review that evaluates contribution, methods, and presentation. Discipline-aware.

## Usage

```
/peer-review draft [file or description]   # Draft a full peer review
/peer-review major-revisions               # Draft a review recommending major revisions
/peer-review structure-only               # Generate review structure without content
```

## Workflow

### Before drafting

Ask the user for:
1. The journal or venue (shapes expectations, scope, and conventions)
2. The manuscript's stated contribution (or ask user to summarize in 2–3 sentences)
3. The user's overall assessment: accept / minor revisions / major revisions / reject
4. The user's key strengths assessment
5. The user's key concerns (can be rough — will be organized and elaborated)
6. Whether they have specific methodological concerns to address

If the user has the manuscript available, read it directly before proceeding.

### Review Structure

**Opening paragraph:**
State the paper's topic, approach, and claimed contribution neutrally.
Do not yet reveal recommendation. Frame the review's scope.

**Summary of the contribution:**
2–3 sentences on what the paper does and what it adds to the field.
This shows the author you read carefully and understand their goals.

**Major concerns:**
Numbered. Each should:
- Describe the specific problem clearly
- Explain why it matters (methodologically, conceptually, empirically)
- Suggest a path to address it (where possible)

Typical major concern categories:
- Conceptual / theoretical gaps or inconsistencies
- Methodological limitations that affect conclusions
- Missing analyses, comparisons, or robustness checks
- Claims that outrun the evidence
- Missing engagement with key literature

**Minor concerns:**
Numbered. Shorter. Prose-level, terminology, citation gaps, presentation issues.

**Recommendation:**
State the decision recommendation clearly:
- Accept as is (rare)
- Minor revisions (no major re-review needed)
- Major revisions (re-review required)
- Reject (contribution insufficient or problems unresolvable)
Include brief rationale tied to the major concerns.

### Tone guidance

Academic peer review should be:
- Specific and evidence-based (not "the paper is weak" but "the analysis in section 3
  does not account for X, which matters because...")
- Constructive (describe the path to a publishable paper, not just its failures)
- Collegial (anonymous, but written as if the author will know who you are)
- Balanced (acknowledge genuine strengths alongside concerns)

Flag: reviews that are vague, purely critical without path forward, or dismissive in tone.
The field's quality improves when reviews are genuinely helpful.

## Output Format

Standard prose review, 400–1000 words depending on the scope of concerns.
Numbered major and minor concerns for easy reference by authors and editor.
