-- RaDE Integration: Add predefined issue options for animal/rabies exposure
-- These entries appear in the "Medical Problems" issue type dropdown in the Add Issue modal.
--
-- To apply:
--   INSERT INTO list_options ...
--
-- To revert:
--   DELETE FROM list_options WHERE list_id = 'medical_problem_issue_list'
--     AND option_id IN ('animal_exposure', 'potential_rabies_exposure');

INSERT INTO list_options (list_id, option_id, title, seq, is_default, activity)
VALUES
  ('medical_problem_issue_list', 'animal_exposure', 'Animal exposure', 5, 0, 1),
  ('medical_problem_issue_list', 'potential_rabies_exposure', 'Potential rabies exposure', 6, 0, 1)
ON DUPLICATE KEY UPDATE activity = 1, title = VALUES(title);
