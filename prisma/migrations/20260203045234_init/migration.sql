-- CreateTable
CREATE TABLE "Dynasty" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "gameVersion" TEXT,
    "startYear" INTEGER,
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Dynasty_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Season" (
    "id" TEXT NOT NULL,
    "dynastyId" TEXT NOT NULL,
    "year" INTEGER NOT NULL,
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Season_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Conference" (
    "id" TEXT NOT NULL,
    "dynastyId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "abbreviation" TEXT,
    "subdivision" TEXT,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Conference_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "School" (
    "id" TEXT NOT NULL,
    "dynastyId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "abbreviation" TEXT,
    "mascot" TEXT,
    "city" TEXT,
    "state" TEXT,
    "primaryColor" TEXT,
    "secondaryColor" TEXT,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "School_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ConferenceMembership" (
    "id" TEXT NOT NULL,
    "dynastyId" TEXT NOT NULL,
    "seasonId" TEXT NOT NULL,
    "schoolId" TEXT NOT NULL,
    "conferenceId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ConferenceMembership_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TeamSeason" (
    "id" TEXT NOT NULL,
    "dynastyId" TEXT NOT NULL,
    "seasonId" TEXT NOT NULL,
    "schoolId" TEXT NOT NULL,
    "role" TEXT,
    "conferenceId" TEXT,
    "wins" INTEGER,
    "losses" INTEGER,
    "confWins" INTEGER,
    "confLosses" INTEGER,
    "bowlWins" INTEGER,
    "bowlLosses" INTEGER,
    "rivalryRecord" TEXT,
    "confChamp" BOOLEAN NOT NULL DEFAULT false,
    "natChamp" BOOLEAN NOT NULL DEFAULT false,
    "firstDowns" INTEGER,
    "thirdDownConvPct" DOUBLE PRECISION,
    "fourthDownConvPct" DOUBLE PRECISION,
    "penaltyYardage" INTEGER,
    "redzoneTdPct" DOUBLE PRECISION,
    "defRedzoneTdPct" DOUBLE PRECISION,
    "offensivePpg" DOUBLE PRECISION,
    "teamPtsAllowedPerGame" DOUBLE PRECISION,
    "avgPointDifferential" DOUBLE PRECISION,
    "passingLeaderName" TEXT,
    "passingLeaderYards" INTEGER,
    "teamPassYpg" DOUBLE PRECISION,
    "rushingLeaderName" TEXT,
    "rushingLeaderYards" INTEGER,
    "teamRushYpg" DOUBLE PRECISION,
    "receivingLeaderName" TEXT,
    "receivingLeaderYards" INTEGER,
    "tackleLeaderName" TEXT,
    "tackleLeaderTackles" INTEGER,
    "sackLeaderName" TEXT,
    "sackLeaderSacks" DOUBLE PRECISION,
    "teamSacksPerGame" DOUBLE PRECISION,
    "intLeaderName" TEXT,
    "intLeaderInts" INTEGER,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "TeamSeason_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Player" (
    "id" TEXT NOT NULL,
    "dynastyId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "position" TEXT,
    "archetype" TEXT,
    "heightFeet" INTEGER,
    "heightInches" INTEGER,
    "heightTotalInches" INTEGER,
    "weight" INTEGER,
    "hometown" TEXT,
    "homeState" TEXT,
    "stars" INTEGER,
    "devTrait" TEXT,
    "gemBust" TEXT,
    "positionRank" INTEGER,
    "nationalRank" INTEGER,
    "currentSchoolId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Player_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PlayerSeason" (
    "id" TEXT NOT NULL,
    "dynastyId" TEXT NOT NULL,
    "seasonId" TEXT NOT NULL,
    "playerId" TEXT NOT NULL,
    "schoolId" TEXT NOT NULL,
    "classYear" TEXT,
    "position" TEXT,
    "overallStart" INTEGER,
    "overallEnd" INTEGER,
    "gamesPlayed" INTEGER,
    "gamesStarted" INTEGER,
    "snapsPlayed" INTEGER,
    "downsPlayed" INTEGER,
    "pwar" DOUBLE PRECISION,
    "passerRating" DOUBLE PRECISION,
    "completions" INTEGER,
    "passAttempts" INTEGER,
    "passingYards" INTEGER,
    "passingTds" INTEGER,
    "interceptions" INTEGER,
    "tdIntRatio" DOUBLE PRECISION,
    "passingYardsPerGame" DOUBLE PRECISION,
    "completionPct" DOUBLE PRECISION,
    "passingYardsPerAttempt" DOUBLE PRECISION,
    "longestPass" INTEGER,
    "sacksTaken" INTEGER,
    "rushAttempts" INTEGER,
    "rushingYards" INTEGER,
    "yardsPerCarry" DOUBLE PRECISION,
    "rushingTds" INTEGER,
    "rushingYardsPerGame" DOUBLE PRECISION,
    "fumbles" INTEGER,
    "brokenTackles" INTEGER,
    "yardsAfterContact" INTEGER,
    "yacPerRush" DOUBLE PRECISION,
    "rushingLong" INTEGER,
    "rushes20Plus" INTEGER,
    "receptions" INTEGER,
    "receivingYards" INTEGER,
    "yardsPerCatch" DOUBLE PRECISION,
    "receivingYardsPerGame" DOUBLE PRECISION,
    "receivingTds" INTEGER,
    "receivingYac" INTEGER,
    "yacPerCatch" DOUBLE PRECISION,
    "receivingLong" INTEGER,
    "drops" INTEGER,
    "sacksAllowed" INTEGER,
    "tackles" INTEGER,
    "soloTackles" INTEGER,
    "assistedTackles" INTEGER,
    "tacklesForLoss" INTEGER,
    "sacks" DOUBLE PRECISION,
    "interceptionsMade" INTEGER,
    "interceptionReturnYards" INTEGER,
    "returnPerInterception" DOUBLE PRECISION,
    "passesDefensed" INTEGER,
    "forcedFumbles" INTEGER,
    "fumbleRecoveries" INTEGER,
    "fumbleRecoveryYards" INTEGER,
    "blocks" INTEGER,
    "safeties" INTEGER,
    "defensiveTds" INTEGER,
    "fgMade" INTEGER,
    "fgAttempted" INTEGER,
    "fgPercentage" DOUBLE PRECISION,
    "fgLong" INTEGER,
    "fgBlocked" INTEGER,
    "xpMade" INTEGER,
    "xpAttempted" INTEGER,
    "xpPercentage" DOUBLE PRECISION,
    "fgMade17_29" INTEGER,
    "fgAttempted17_29" INTEGER,
    "fgPct17_29" DOUBLE PRECISION,
    "fgMade30_39" INTEGER,
    "fgAttempted30_39" INTEGER,
    "fgPct30_39" DOUBLE PRECISION,
    "fgMade40_49" INTEGER,
    "fgAttempted40_49" INTEGER,
    "fgPct40_49" DOUBLE PRECISION,
    "fgMade50Plus" INTEGER,
    "fgAttempted50Plus" INTEGER,
    "fgPct50Plus" DOUBLE PRECISION,
    "kickoffs" INTEGER,
    "kickoffTouchbacks" INTEGER,
    "punts" INTEGER,
    "puntYards" INTEGER,
    "yardsPerPunt" DOUBLE PRECISION,
    "netPuntYards" INTEGER,
    "netYardsPerPunt" DOUBLE PRECISION,
    "puntsBlocked" INTEGER,
    "puntsInside20" INTEGER,
    "puntTouchbacks" INTEGER,
    "puntLong" INTEGER,
    "kickReturns" INTEGER,
    "kickReturnYards" INTEGER,
    "kickReturnAverage" DOUBLE PRECISION,
    "kickReturnTds" INTEGER,
    "kickReturnLong" INTEGER,
    "puntReturns" INTEGER,
    "puntReturnYards" INTEGER,
    "puntReturnAverage" DOUBLE PRECISION,
    "puntReturnTds" INTEGER,
    "puntReturnLong" INTEGER,
    "deadZone" INTEGER,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "PlayerSeason_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Recruit" (
    "id" TEXT NOT NULL,
    "dynastyId" TEXT NOT NULL,
    "seasonId" TEXT NOT NULL,
    "schoolId" TEXT NOT NULL,
    "playerName" TEXT NOT NULL,
    "classYear" TEXT,
    "position" TEXT,
    "tendency" TEXT,
    "positionRank" INTEGER,
    "nationalRank" INTEGER,
    "stars" INTEGER,
    "hometown" TEXT,
    "homeState" TEXT,
    "heightFeet" INTEGER,
    "heightInches" INTEGER,
    "heightTotalInches" INTEGER,
    "weight" INTEGER,
    "devTrait" TEXT,
    "overall" INTEGER,
    "gemBust" TEXT,
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Recruit_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Game" (
    "id" TEXT NOT NULL,
    "dynastyId" TEXT NOT NULL,
    "seasonId" TEXT NOT NULL,
    "schoolId" TEXT NOT NULL,
    "opponentSchoolId" TEXT,
    "week" INTEGER,
    "phase" TEXT,
    "location" TEXT,
    "result" TEXT,
    "teamScore" INTEGER,
    "opponentScore" INTEGER,
    "opponentRank" INTEGER,
    "isRivalry" BOOLEAN NOT NULL DEFAULT false,
    "opponentName" TEXT,
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Game_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Award" (
    "id" TEXT NOT NULL,
    "dynastyId" TEXT NOT NULL,
    "seasonId" TEXT NOT NULL,
    "awardType" TEXT NOT NULL,
    "winnerPlayerId" TEXT,
    "winnerSchoolId" TEXT,
    "winnerText" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Award_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "Dynasty_name_idx" ON "Dynasty"("name");

-- CreateIndex
CREATE INDEX "Season_dynastyId_idx" ON "Season"("dynastyId");

-- CreateIndex
CREATE UNIQUE INDEX "Season_dynastyId_year_key" ON "Season"("dynastyId", "year");

-- CreateIndex
CREATE INDEX "Conference_dynastyId_idx" ON "Conference"("dynastyId");

-- CreateIndex
CREATE UNIQUE INDEX "Conference_dynastyId_name_key" ON "Conference"("dynastyId", "name");

-- CreateIndex
CREATE INDEX "School_dynastyId_idx" ON "School"("dynastyId");

-- CreateIndex
CREATE UNIQUE INDEX "School_dynastyId_name_key" ON "School"("dynastyId", "name");

-- CreateIndex
CREATE INDEX "ConferenceMembership_dynastyId_seasonId_idx" ON "ConferenceMembership"("dynastyId", "seasonId");

-- CreateIndex
CREATE UNIQUE INDEX "ConferenceMembership_dynastyId_seasonId_schoolId_key" ON "ConferenceMembership"("dynastyId", "seasonId", "schoolId");

-- CreateIndex
CREATE INDEX "TeamSeason_dynastyId_seasonId_idx" ON "TeamSeason"("dynastyId", "seasonId");

-- CreateIndex
CREATE UNIQUE INDEX "TeamSeason_dynastyId_seasonId_schoolId_key" ON "TeamSeason"("dynastyId", "seasonId", "schoolId");

-- CreateIndex
CREATE INDEX "Player_dynastyId_idx" ON "Player"("dynastyId");

-- CreateIndex
CREATE INDEX "Player_name_idx" ON "Player"("name");

-- CreateIndex
CREATE INDEX "PlayerSeason_dynastyId_seasonId_idx" ON "PlayerSeason"("dynastyId", "seasonId");

-- CreateIndex
CREATE UNIQUE INDEX "PlayerSeason_dynastyId_seasonId_playerId_key" ON "PlayerSeason"("dynastyId", "seasonId", "playerId");

-- CreateIndex
CREATE INDEX "Recruit_dynastyId_seasonId_idx" ON "Recruit"("dynastyId", "seasonId");

-- CreateIndex
CREATE INDEX "Game_dynastyId_seasonId_idx" ON "Game"("dynastyId", "seasonId");

-- CreateIndex
CREATE INDEX "Award_dynastyId_seasonId_idx" ON "Award"("dynastyId", "seasonId");

-- CreateIndex
CREATE INDEX "Award_awardType_idx" ON "Award"("awardType");

-- AddForeignKey
ALTER TABLE "Season" ADD CONSTRAINT "Season_dynastyId_fkey" FOREIGN KEY ("dynastyId") REFERENCES "Dynasty"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Conference" ADD CONSTRAINT "Conference_dynastyId_fkey" FOREIGN KEY ("dynastyId") REFERENCES "Dynasty"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "School" ADD CONSTRAINT "School_dynastyId_fkey" FOREIGN KEY ("dynastyId") REFERENCES "Dynasty"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ConferenceMembership" ADD CONSTRAINT "ConferenceMembership_dynastyId_fkey" FOREIGN KEY ("dynastyId") REFERENCES "Dynasty"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ConferenceMembership" ADD CONSTRAINT "ConferenceMembership_seasonId_fkey" FOREIGN KEY ("seasonId") REFERENCES "Season"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ConferenceMembership" ADD CONSTRAINT "ConferenceMembership_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ConferenceMembership" ADD CONSTRAINT "ConferenceMembership_conferenceId_fkey" FOREIGN KEY ("conferenceId") REFERENCES "Conference"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TeamSeason" ADD CONSTRAINT "TeamSeason_dynastyId_fkey" FOREIGN KEY ("dynastyId") REFERENCES "Dynasty"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TeamSeason" ADD CONSTRAINT "TeamSeason_seasonId_fkey" FOREIGN KEY ("seasonId") REFERENCES "Season"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TeamSeason" ADD CONSTRAINT "TeamSeason_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TeamSeason" ADD CONSTRAINT "TeamSeason_conferenceId_fkey" FOREIGN KEY ("conferenceId") REFERENCES "Conference"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Player" ADD CONSTRAINT "Player_dynastyId_fkey" FOREIGN KEY ("dynastyId") REFERENCES "Dynasty"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Player" ADD CONSTRAINT "Player_currentSchoolId_fkey" FOREIGN KEY ("currentSchoolId") REFERENCES "School"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PlayerSeason" ADD CONSTRAINT "PlayerSeason_dynastyId_fkey" FOREIGN KEY ("dynastyId") REFERENCES "Dynasty"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PlayerSeason" ADD CONSTRAINT "PlayerSeason_seasonId_fkey" FOREIGN KEY ("seasonId") REFERENCES "Season"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PlayerSeason" ADD CONSTRAINT "PlayerSeason_playerId_fkey" FOREIGN KEY ("playerId") REFERENCES "Player"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PlayerSeason" ADD CONSTRAINT "PlayerSeason_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Recruit" ADD CONSTRAINT "Recruit_dynastyId_fkey" FOREIGN KEY ("dynastyId") REFERENCES "Dynasty"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Recruit" ADD CONSTRAINT "Recruit_seasonId_fkey" FOREIGN KEY ("seasonId") REFERENCES "Season"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Recruit" ADD CONSTRAINT "Recruit_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Game" ADD CONSTRAINT "Game_dynastyId_fkey" FOREIGN KEY ("dynastyId") REFERENCES "Dynasty"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Game" ADD CONSTRAINT "Game_seasonId_fkey" FOREIGN KEY ("seasonId") REFERENCES "Season"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Game" ADD CONSTRAINT "Game_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Game" ADD CONSTRAINT "Game_opponentSchoolId_fkey" FOREIGN KEY ("opponentSchoolId") REFERENCES "School"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Award" ADD CONSTRAINT "Award_dynastyId_fkey" FOREIGN KEY ("dynastyId") REFERENCES "Dynasty"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Award" ADD CONSTRAINT "Award_seasonId_fkey" FOREIGN KEY ("seasonId") REFERENCES "Season"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Award" ADD CONSTRAINT "Award_winnerPlayerId_fkey" FOREIGN KEY ("winnerPlayerId") REFERENCES "Player"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Award" ADD CONSTRAINT "Award_winnerSchoolId_fkey" FOREIGN KEY ("winnerSchoolId") REFERENCES "School"("id") ON DELETE SET NULL ON UPDATE CASCADE;
