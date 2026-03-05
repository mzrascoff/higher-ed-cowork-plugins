# /syllabus

Build a complete syllabus from scratch, or revise an existing one. Applies backwards design:
starts from learning objectives, aligns assessments, then structures the course schedule.

## Usage

```
/syllabus new                  # Build a new syllabus from scratch
/syllabus revise [file]        # Revise an existing syllabus
/syllabus objectives           # Review and strengthen learning objectives only
/syllabus schedule             # Build or revise the course schedule only
/syllabus policies             # Draft or review course policies only
```

## Workflow

### For /syllabus new

Ask the user for:
1. Course title, number, and level (undergraduate / graduate)
2. Credit hours and meeting pattern (lecture, seminar, lab, online)
3. Student population and any prerequisite context
4. What students should be able to do by the end of the course (ask for their draft
   objectives or their rough sense — don't skip this step)
5. Major assignments they have in mind (or ask them to describe the assessment approach)
6. Whether they have any materials to build from (prior syllabus, course description, etc.)

Then:
1. Draft 4–6 learning objectives using action verbs at appropriate Bloom's levels
2. Verify the objectives with the user before proceeding
3. Map each objective to at least one assessment
4. Build a course schedule working backwards from the final assessment
5. Draft the full syllabus document
6. Note any institutional boilerplate the user needs to add (accessibility statement,
   academic integrity, etc.)

If connected to Google Workspace or M365 via ~~google-workspace~~ or ~~microsoft-365~~:
- Search for any existing syllabus templates or prior versions to build from
- Save the completed syllabus to the user's preferred location

### For /syllabus revise

Read the existing syllabus, then:
1. Identify the stated learning objectives (or note if none are stated)
2. Check alignment: do the assessments map to the objectives?
3. Check the schedule: is it realistic? Overpacked?
4. Check policies: are they clear? Missing anything standard?
5. Present a prioritized list of suggested revisions
6. Ask which areas to address first

## Output Format

Produce the syllabus as a formatted document (Markdown or Word-compatible depending on context).
Use clear headings for each section. Mark placeholder items the user must fill in with [BRACKETS].
