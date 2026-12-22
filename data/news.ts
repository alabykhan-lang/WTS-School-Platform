/**
 * Temporary public-news source.
 *
 * Replace this module with the authorised, read-only WTS publishing API when
 * the school-management publishing service is available. Keep the visibility
 * checks in this module (or their API equivalent) at the public boundary.
 */

export const newsCategories = [
  { id: "announcements", label: "Announcements" },
  { id: "school-events", label: "School Events" },
  { id: "academic-news", label: "Academic News" },
  { id: "competitions", label: "Competitions" },
  { id: "excursions", label: "Excursions" },
  { id: "examination-notices", label: "Examination Notices" },
  { id: "resumption-holiday-notices", label: "Resumption and Holiday Notices" },
  { id: "awards-achievements", label: "Awards and Achievements" },
  { id: "graduation-valedictory", label: "Graduation and Valedictory Activities" },
] as const;

export type NewsCategoryId = (typeof newsCategories)[number]["id"];
export type NewsStatus = "draft" | "pending-approval" | "published" | "archived";

export type NewsItem = {
  id: string;
  slug: string;
  title: string;
  summary: string;
  content: readonly string[];
  category: NewsCategoryId;
  featuredImage?: {
    src: string;
    alt: string;
  };
  publishedAt?: string;
  eventDate?: string;
  author: string;
  status: NewsStatus;
  pinned: boolean;
  expiresAt?: string;
  showPublicly: boolean;
};

const localNews: readonly NewsItem[] = [];

export function getNewsCategory(categoryId: NewsCategoryId) {
  return newsCategories.find((category) => category.id === categoryId)!;
}

export function isPublicNewsItem(item: NewsItem, asOf = new Date()) {
  if (item.status !== "published" || !item.showPublicly) return false;
  if (!item.publishedAt) return false;
  return !item.expiresAt || new Date(item.expiresAt).getTime() >= asOf.getTime();
}

function newsTimestamp(item: NewsItem) {
  return item.publishedAt ? new Date(item.publishedAt).getTime() : 0;
}

export function getPublicNewsItems(asOf = new Date()) {
  return [...localNews]
    .filter((item) => isPublicNewsItem(item, asOf))
    .sort((first, second) => {
      if (first.pinned !== second.pinned) return Number(second.pinned) - Number(first.pinned);
      return newsTimestamp(second) - newsTimestamp(first);
    });
}

export function getPublicNewsItemBySlug(slug: string, asOf = new Date()) {
  return getPublicNewsItems(asOf).find((item) => item.slug === slug);
}

export function getRelatedPublicNewsItems(item: NewsItem, limit = 3) {
  const items = getPublicNewsItems().filter((candidate) => candidate.slug !== item.slug);
  const sameCategory = items.filter((candidate) => candidate.category === item.category);
  return [...sameCategory, ...items.filter((candidate) => candidate.category !== item.category)].slice(0, limit);
}

/** Only dated, publicly approved announcements are indexable. */
export function getIndexablePublicNewsItems(): Array<NewsItem & { publishedAt: string }> {
  return getPublicNewsItems().filter((item): item is NewsItem & { publishedAt: string } => Boolean(item.publishedAt));
}

export function formatNewsPublicationDate(item: NewsItem) {
  if (!item.publishedAt) return "Publication date to be confirmed";

  return new Intl.DateTimeFormat("en-NG", {
    day: "numeric",
    month: "long",
    year: "numeric",
  }).format(new Date(item.publishedAt));
}
