-- Locate an incomplete episode
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.episodes (id TEXT PRIMARY KEY, audio TEXT, transcript TEXT);

INSERT INTO unishop.episodes VALUES ('E1', 'Ready', 'Ready'), ('E2', 'Ready', NULL), ('E3', NULL, 'Draft');

SELECT id, audio, transcript
FROM unishop.episodes
ORDER BY id;

SELECT id
FROM unishop.episodes
WHERE audio = 'Ready'
AND transcript IS NULL;
