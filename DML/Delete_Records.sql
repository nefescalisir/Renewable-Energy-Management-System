INSERT INTO energysources (source_name, description)
VALUES ('Test Source', 'Temporary record for deletion');

DELETE FROM energysources
WHERE source_name = 'Test Source'
RETURNING *;
