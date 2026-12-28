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

function magazineGallery(category: string, categoryLabel: string, photos: readonly (readonly [string, string])[]) {
  return photos.map(([src, alt]) => ({
    src, alt, category, categoryLabel, title: alt, text: null, className: undefined,
  }));
}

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
  ...magazineGallery("competitions", "Competitions", [
    ["/images/gallery/competitions-1.webp", "Students receiving a competition prize with officials"],
    ["/images/gallery/competitions-2.webp", "Students proudly holding their competition gift"],
    ["/images/gallery/competitions-3.webp", "Learners displaying certificates and awards"],
    ["/images/gallery/competitions-4.webp", "Students and teacher celebrating an award"],
    ["/images/gallery/competitions-5.webp", "A learner receiving a prize at a school competition"],
    ["/images/gallery/competitions-6.webp", "Students receiving fans as competition prizes"],
  ]),
  ...magazineGallery("sports", "Sports", [
    ["/images/gallery/sports-1.webp", "Students gathered for a school sports event"],
    ["/images/gallery/sports-2.webp", "A school team posing together on the field"],
    ["/images/gallery/sports-3.webp", "Learners in sports kit at an inter-house event"],
    ["/images/gallery/sports-4.webp", "A student receiving a trophy and certificate"],
    ["/images/gallery/sports-5.webp", "Celebrating a trophy win at sports day"],
  ]),
  ...magazineGallery("excursions", "Excursions", [
    ["/images/gallery/excursions-1.webp", "Students exploring exhibits on an educational excursion"],
    ["/images/gallery/excursions-2.webp", "Learners and teachers posing during an excursion"],
    ["/images/gallery/excursions-3.webp", "Students viewing artwork at a gallery visit"],
    ["/images/gallery/excursions-4.webp", "Group photograph at an excursion landmark"],
    ["/images/gallery/excursions-5.webp", "Students enjoying the view on an excursion"],
  ]),
  ...magazineGallery("others", "Others", [
    ["/images/gallery/others-1.webp", "Cultural celebration at the school"],
    ["/images/gallery/others-2.webp", "A cultural dance performance"],
    ["/images/gallery/others-3.webp", "Graduating students in gowns at the valedictory celebration"],
    ["/images/gallery/others-4.webp", "Caps in the air at graduation"],
    ["/images/gallery/others-5.webp", "The school community gathered together"],
    ["/images/gallery/others-6.webp", "Students smiling together at a school event"],
  ]),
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
  { id: "others", label: "Others" },
  { id: "graduation", label: "Graduation" },
] as const;

export type GalleryCategoryId = (typeof galleryCategories)[number]["id"];

export const alumni = [
  { name: "Bello Koyyum Adewale", ambition: "Software Engineer", photo: "/images/alumni/bello-koyyum-adewale.webp" },
  { name: "Azeez Warith Olayide", ambition: "Footballer", photo: "/images/alumni/azeez-warith-olayide.webp" },
  { name: "Adepoju Abdul Azeez Tunde", ambition: "Civil Engineer", photo: "/images/alumni/adepoju-abdul-azeez-tunde.webp" },
  { name: "Mustapha Yusuph Opeyemi", ambition: "Computer Scientist", photo: "/images/alumni/mustapha-yusuph-opeyemi.webp" },
  { name: "Ibrahim Ismail Alabi", ambition: "Computer Scientist", photo: "/images/alumni/ibrahim-ismail-alabi.webp" },
  { name: "Abdulrasak Abdulmukit Adesina", ambition: "Engineer", photo: "/images/alumni/abdulrasak-abdulmukit-adesina.webp" },
  { name: "Alabi Ridollahi Ayomide", ambition: "Medical Doctor", photo: "/images/alumni/alabi-ridollahi-ayomide.webp" },
  { name: "Maruf Hanifat Adunni", ambition: "Medical Laboratory Scientist", photo: "/images/alumni/maruf-hanifat-adunni.webp" },
  { name: "Okeleye Prayer Fumilayo", ambition: "Lecturer", photo: "/images/alumni/okeleye-prayer-fumilayo.webp" },
  { name: "Yusuf Toheeb Idowu", ambition: "Physiotherapist", photo: "/images/alumni/yusuf-toheeb-idowu.webp" },
  { name: "Aderinto Abdulsamad", ambition: "Medical Doctor", photo: "/images/alumni/aderinto-abdulsamad.webp" },
  { name: "Sangotoro Bose Rosemarie", ambition: "Linguist", photo: "/images/alumni/sangotoro-bose-rosemarie.webp" },
  { name: "Abdul Lateef Fridaos Odunyemi", ambition: "Medical Laboratory Scientist", photo: "/images/alumni/abdul-lateef-fridaos-odunyemi.webp" },
  { name: "Balode Stella Ayomide", ambition: "Teacher", photo: "/images/alumni/balode-stella-ayomide.webp" },
  { name: "Soliu Alimat Ajoke", ambition: "Microbiologist", photo: "/images/alumni/soliu-alimat-ajoke.webp" },
  { name: "Dauda Aliyat Titiloye", ambition: "Teacher", photo: "/images/alumni/dauda-aliyat-titiloye.webp" },
  { name: "Ferreira Kayinsola Abosede", ambition: "Nurse", photo: "/images/alumni/ferreira-kayinsola-abosede.webp" },
  { name: "Akande Abdul Malik Olawale", ambition: "Medical Professional", photo: "/images/alumni/akande-abdul-malik-olawale.webp" },
  { name: "Salaudeen Mariam Omolabake", ambition: "Physiotherapist", photo: "/images/alumni/salaudeen-mariam-omolabake.webp" },
  { name: "Ilori Fadilat Opeyemi", ambition: "Nurse", photo: "/images/alumni/ilori-fadilat-opeyemi.webp" },
  { name: "Olojede Victor Eniola", ambition: "Computer Scientist", photo: "/images/alumni/olojede-victor-eniola.webp" },
  { name: "Hammed Khalid Olaitan", ambition: "Footballer", photo: "/images/alumni/hammed-khalid-olaitan.webp" },
  { name: "Oladosu Esther Aderinsola", ambition: "Nurse", photo: "/images/alumni/oladosu-esther-aderinsola.webp" },
  { name: "Okelola Tomilayo", ambition: "Nurse", photo: "/images/alumni/okelola-tomilayo.webp" },
] as const;

export const proprietorPhoto = "/images/proprietor.webp";
