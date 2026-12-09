SELECT CURRENT_DATABASE();
CREATE SCHEMA staging;
CREATE SCHEMA historical;
CREATE SCHEMA reporting;

SELECT schema_name
FROM information_schema.schemata
WHERE schema_name IN (
	'public',
	'staging',
	'historical',
	'reporting'
)
ORDER BY schema_name;


