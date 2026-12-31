'use client';

/**
 * Laat Sanity zelf de afbeelding verkleinen in plaats van de hostingpartij.
 * Andere bronnen gaan ongewijzigd door, die hebben geen verkleinfunctie.
 */
export default function imageLoader({ src, width, quality }: { src: string; width: number; quality?: number }) {
  if (!src.startsWith('https://cdn.sanity.io/')) return src;
  const url = new URL(src);
  url.searchParams.set('w', String(width));
  url.searchParams.set('q', String(quality ?? 75));
  url.searchParams.set('fit', 'max');
  url.searchParams.set('auto', 'format');
  return url.toString();
}
