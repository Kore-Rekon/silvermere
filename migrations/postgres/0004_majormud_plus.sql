-- ============================================================================
-- MajorMUD Plus: character descriptions and character registries
-- ============================================================================

-- A player's description, keyed by the account whose character it belongs to. There is one
-- character per account upstream, so the account is the add-on's user-id key. Deleting the
-- account deletes its description.
CREATE TABLE character_descriptions (
    account_id BIGINT PRIMARY KEY REFERENCES accounts (id) ON DELETE CASCADE, -- the account
    text       TEXT    NOT NULL, -- the description, lines separated by newlines
    approved   BOOLEAN NOT NULL DEFAULT FALSE, -- a sysop has approved it
    updated    BIGINT  NOT NULL -- Unix seconds UTC of the last change
);

-- A character registry, keyed by the character's first name as the add-on keys it. It has no
-- account key and no cascade: a registry outlives its character and account until a sysop
-- removes it, and a new character with the same first name inherits it.
CREATE TABLE character_registries (
    firstname  TEXT    NOT NULL, -- the character first name, the key
    age        INTEGER NOT NULL DEFAULT 0, -- 0 = derive it from time played
    line0      TEXT    NOT NULL DEFAULT '', -- custom line 1
    line1      TEXT    NOT NULL DEFAULT '', -- custom line 2
    line2      TEXT    NOT NULL DEFAULT '', -- custom line 3
    line3      TEXT    NOT NULL DEFAULT '', -- custom line 4
    line4      TEXT    NOT NULL DEFAULT '', -- custom line 5
    line5      TEXT    NOT NULL DEFAULT '', -- custom line 6
    line6      TEXT    NOT NULL DEFAULT '', -- custom line 7
    line7      TEXT    NOT NULL DEFAULT '', -- custom line 8
    line8      TEXT    NOT NULL DEFAULT '', -- custom line 9
    line9      TEXT    NOT NULL DEFAULT '', -- custom line 10
    updated    BIGINT  NOT NULL -- Unix seconds UTC of the last change
);

-- First names are unique case-insensitively, as the character table's are.
CREATE UNIQUE INDEX character_registries_firstname ON character_registries (lower(firstname));
