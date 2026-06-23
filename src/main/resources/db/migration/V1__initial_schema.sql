-- Placeholder migration. Domain tables will be introduced with the order aggregate.
CREATE TABLE app_schema_version_marker (
    id SMALLINT PRIMARY KEY,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO app_schema_version_marker (id) VALUES (1);
