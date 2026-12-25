BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "game_score" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "mode" text NOT NULL,
    "score" double precision NOT NULL,
    "playedSeconds" double precision NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "game_score_user_idx" ON "game_score" USING btree ("authUserId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "practice_attempt" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "lessonKey" text NOT NULL,
    "durationSeconds" double precision NOT NULL,
    "completed" boolean NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "practice_attempt_user_idx" ON "practice_attempt" USING btree ("authUserId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "studio_preference" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "brush" text NOT NULL,
    "colorValue" bigint NOT NULL,
    "brushSize" double precision NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "studio_preference_user_idx" ON "studio_preference" USING btree ("authUserId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "game_score"
    ADD CONSTRAINT "game_score_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "practice_attempt"
    ADD CONSTRAINT "practice_attempt_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "studio_preference"
    ADD CONSTRAINT "studio_preference_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR voxora
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('voxora', '20261225080245633', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261225080245633', "timestamp" = now();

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
