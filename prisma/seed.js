const fs = require("fs");
const path = require("path");
const { PrismaClient } = require("@prisma/client");

const prisma = new PrismaClient();

function loadJson(relativePath) {
  const fullPath = path.join(process.cwd(), relativePath);
  return JSON.parse(fs.readFileSync(fullPath, "utf8"));
}

async function ensureDynasty() {
  const dynasties = await prisma.dynasty.findMany();
  if (dynasties.length > 0) return dynasties;

  const defaultDynasty = await prisma.dynasty.create({
    data: {
      name: "Default Dynasty",
      gameVersion: "CFB 25",
      startYear: 2024
    }
  });

  return [defaultDynasty];
}

async function seedConferencesForDynasty(dynastyId, conferences) {
  if (!conferences.length) return;
  await prisma.conference.createMany({
    data: conferences.map((conf) => ({
      dynastyId,
      name: conf.name,
      abbreviation: conf.abbreviation || null,
      subdivision: conf.subdivision || null,
      isActive: conf.isActive !== false
    })),
    skipDuplicates: true
  });
}

async function seedSchoolsForDynasty(dynastyId, schools) {
  if (!schools.length) return;
  await prisma.school.createMany({
    data: schools.map((school) => ({
      dynastyId,
      name: school.name,
      abbreviation: school.abbreviation || null,
      mascot: school.mascot || null,
      city: school.city || null,
      state: school.state || null,
      primaryColor: school.primaryColor || null,
      secondaryColor: school.secondaryColor || null,
      logoUrl: school.logoUrl || null,
      isActive: school.isActive !== false
    })),
    skipDuplicates: true
  });
}

async function main() {
  const conferences = loadJson("data/fbs_conferences.json");
  const schools = loadJson("data/fbs_schools.json");

  const dynasties = await ensureDynasty();
  for (const dynasty of dynasties) {
    await seedConferencesForDynasty(dynasty.id, conferences);
    await seedSchoolsForDynasty(dynasty.id, schools);
  }

  console.log(
    `Seeded ${conferences.length} conferences and ${schools.length} schools for ${dynasties.length} dynasty(ies).`
  );
}

main()
  .catch((e) => {
    console.error(e);
    process.exit(1);
  })
  .finally(async () => {
    await prisma.$disconnect();
  });
