export const school = {
  name: "Way to Success Standard Schools",
  shortName: "Way to Success",
  motto: "Quality Education with Discipline",
  url: (process.env.NEXT_PUBLIC_SITE_URL || "https://waytosuccessschools.vercel.app").replace(/\/$/, ""),
  phone: "0703 652 1734",
  phoneHref: "tel:+234" + "7036521734",
  whatsappHref: "https://wa.me/2347036521734?text=Hello%20Way%20to%20Success%20Standard%20Schools%2C%20I%20would%20like%20to%20make%20an%20enquiry.",
  admissionsWhatsappHref: "https://wa.me/2347036521734?text=Hello%20Way%20to%20Success%20Standard%20Schools%2C%20I%20would%20like%20to%20enquire%20about%20admission.",
  email: "sambour12@gmail.com",
  emailHref: "mailto:sambour12@gmail.com",
  address: "Ifedapo Community, off Oko-Ijado Road, Ejigbo, Osun State, Nigeria.",
};

export const siteKeywords = [
  "Way to Success Standard Schools",
  "school in Ejigbo",
  "schools in Ejigbo Osun State",
  "private school in Ejigbo",
  "primary school in Ejigbo",
  "secondary school in Ejigbo",
  "quality education with discipline",
  "school admissions Ejigbo",
];

export const programmes = [
  {
    range: "Creche · KG 1–2 · Nursery 1–2",
    title: "Early Years",
    text: "A warm beginning built around language, play, confidence, good habits and curiosity.",
    image: "/images/early.webp",
    alt: "Early Years pupils and teachers at Way to Success Standard Schools",
  },
  {
    range: "Primary 1 — Primary 5",
    title: "Primary School",
    text: "Strong foundations in literacy, numeracy, science, creativity and responsible citizenship.",
  },
  {
    range: "JSS 1 — SS 3",
    title: "Secondary School",
    text: "Focused academic preparation, practical learning, leadership and examination readiness.",
  },
];

export const values = [
  ["01", "Purposeful teaching", "Clear lessons, regular assessment and close attention to every learner’s progress."],
  ["02", "Discipline with care", "Respect, responsibility and good conduct are developed as part of everyday school life."],
  ["03", "One complete journey", "A trusted school community from Creche through Senior Secondary School."],
  ["04", "Growing opportunity", "Learning, creativity, leadership and memorable experiences beyond the classroom."],
];

export const eventPhotos = [
  { src: "/images/cultural-1.webp", alt: "Two seated performers in traditional dress holding microphones at a WTS cultural event" },
  { src: "/images/cultural-2.webp", alt: "Performer in a gold headwrap speaking into a microphone at the school event" },
  { src: "/images/cultural-3.webp", alt: "Three performers in patterned outfits under a canopy at the cultural event" },
  { src: "/images/cultural-4.webp", alt: "A performer crouches in front of the audience at the outdoor school event" },
  { src: "/images/cultural-5.webp", alt: "Group in blue traditional dress outside a building at the cultural event" },
  { src: "/images/cultural-6.webp", alt: "Participants lined up in matching blue tunics and caps at the school event" },
] as const;

export const galleryImages = [
  ...eventPhotos.map(photo => ({
    ...photo, category: "events", categoryLabel: "Events",
    title: null, text: null, className: undefined,
  })),
  {
    src: "/images/graduation.webp",
    alt: "Way to Success Standard Schools graduating class at their valedictory celebration",
    title: "Celebrating a milestone",
    text: "A proud moment for the school community and its graduating learners.",
    category: "graduation",
    categoryLabel: "Graduation",
    className: "galleryFeature",
  },
  {
    src: "/images/campus1.webp",
    alt: "Way to Success Standard Schools campus in Ifedapo Community, Ejigbo",
    title: "Our school community",
    text: "A welcoming place for learning and growth.",
    category: "daily-school-life",
    categoryLabel: "Daily School Life",
    className: undefined,
  },
  {
    src: "/images/campus2.webp",
    alt: "A view across the Way to Success Standard Schools campus",
    title: "A growing journey",
    text: "From humble beginnings to a wider horizon.",
    category: "daily-school-life",
    categoryLabel: "Daily School Life",
    className: undefined,
  },
  {
    src: "/images/classroom.webp",
    alt: "Pupils learning together in a Way to Success Standard Schools classroom",
    title: "Learning with purpose",
    text: "Guided, active and personal classroom learning.",
    category: "academic-activities",
    categoryLabel: "Academic Activities",
    className: undefined,
  },
  {
    src: "/images/students.webp",
    alt: "Way to Success Standard Schools students together in their school uniforms",
    title: "Learning together",
    text: "A community where learners are known and encouraged.",
    category: "daily-school-life",
    categoryLabel: "Daily School Life",
    className: undefined,
  },
  {
    src: "/images/early.webp",
    alt: "Early Years pupils and teachers at Way to Success Standard Schools",
    title: "A confident beginning",
    text: "Early learning with care, joy and curiosity.",
    category: "academic-activities",
    categoryLabel: "Academic Activities",
    className: undefined,
  },
] as const;

export const galleryCategories = [
  { id: "all", label: "All" },
  { id: "competitions", label: "Competitions" },
  { id: "daily-school-life", label: "Daily School Life" },
  { id: "academic-activities", label: "Academic Activities" },
  { id: "events", label: "Events" },
  { id: "excursions", label: "Excursions" },
  { id: "sports", label: "Sports" },
  { id: "awards-achievements", label: "Awards and Achievements" },
  { id: "graduation", label: "Graduation" },
] as const;

export type GalleryCategoryId = (typeof galleryCategories)[number]["id"];
