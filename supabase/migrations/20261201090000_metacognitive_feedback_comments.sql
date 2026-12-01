/*
  # Written researcher feedback per metacognitive category

  Adds an optional comment for each of the four metacognitive ratings
  (Planning, Monitoring and Attempt, Critical Scrutiny of AI, Evaluation).

  - Ratings stay qualitative categories; these columns only hold text.
  - No policy changes: the existing researcher-only write policies and the
    student "own approved rows only" read policy also cover these columns,
    so a student sees a comment only after the assessment is approved.
*/

ALTER TABLE assessments ADD COLUMN IF NOT EXISTS metacog_planning_feedback text;
ALTER TABLE assessments ADD COLUMN IF NOT EXISTS metacog_monitoring_feedback text;
ALTER TABLE assessments ADD COLUMN IF NOT EXISTS metacog_scrutiny_feedback text;
ALTER TABLE assessments ADD COLUMN IF NOT EXISTS metacog_evaluation_feedback text;
