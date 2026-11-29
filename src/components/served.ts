/** The address of a file the site serves (under `public/`, a path like `images/…`), whatever the site's base path. */
export const served = (path: string): string => `${import.meta.env.BASE_URL}${path}`;
