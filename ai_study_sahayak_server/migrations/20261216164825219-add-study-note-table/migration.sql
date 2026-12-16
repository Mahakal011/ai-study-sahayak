BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "study_note" (
    "id" bigserial PRIMARY KEY,
    "title" text NOT NULL,
    "subject" text NOT NULL,
    "noteText" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);


--
-- MIGRATION VERSION FOR ai_study_sahayak
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('ai_study_sahayak', '20261216164825219-add-study-note-table', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261216164825219-add-study-note-table', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
