/**
 * A story scene's heading (its place), for
 * screen readers and for the focus after a screen change (`tabIndex={-1}`,
 * scene-focus.ts; UI redesign §3.7 E), as free time's. It is not shown (user
 * decision 2026-11-11, after playing on an iPhone): the header above the scene
 * shows where the couple are. A running tour's tag (「ツアー・見学」, tour stage
 * 2a) is read before the name.
 */
export function SceneHeading({ label, badge }: { label: string; badge?: string }) {
  return <h1 className="sr-only" tabIndex={-1} data-testid="scene-heading">{badge ? `${badge} ${label}` : label}</h1>;
}

