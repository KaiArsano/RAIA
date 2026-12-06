"""Generate the Phase 03 explanatory predictive-quotient SVG figure."""
from pathlib import Path

OUT = Path(__file__).resolve().parents[2] / "figures" / "phase03_predictive_quotient.svg"
OUT.parent.mkdir(parents=True, exist_ok=True)

svg = """<svg xmlns="http://www.w3.org/2000/svg" width="900" height="430" viewBox="0 0 900 430">
<defs><marker id="arrow" markerWidth="10" markerHeight="10" refX="8" refY="3" orient="auto"><path d="M0,0 L0,6 L9,3 z" fill="#64748b"/></marker></defs>
<rect width="900" height="430" fill="#ffffff"/>
<text x="450" y="34" text-anchor="middle" font-family="sans-serif" font-size="22" font-weight="bold" fill="#172033">Observed episodic histories</text>
<g font-family="sans-serif" text-anchor="middle">
<g fill="#2563eb"><circle cx="105" cy="105" r="34"/><circle cx="235" cy="105" r="34"/></g>
<g fill="#0f766e"><circle cx="365" cy="105" r="34"/><circle cx="495" cy="105" r="34"/></g>
<g fill="#7c3aed"><circle cx="625" cy="105" r="34"/><circle cx="755" cy="105" r="34"/></g>
<g fill="white" font-size="18" font-weight="bold"><text x="105" y="112">h0</text><text x="235" y="112">h1</text><text x="365" y="112">h2</text><text x="495" y="112">h3</text><text x="625" y="112">h4</text><text x="755" y="112">h5</text></g>
<g fill="#475569" font-size="12"><text x="105" y="158">L0</text><text x="235" y="158">L1</text><text x="365" y="158">L2</text><text x="495" y="158">L3</text><text x="625" y="158">L4</text><text x="755" y="158">L5</text></g>
</g>
<g stroke="#64748b" stroke-width="2" fill="none" marker-end="url(#arrow)">
<path d="M105 178 L170 275"/><path d="M235 178 L170 275"/>
<path d="M365 178 L430 275"/><path d="M495 178 L430 275"/>
<path d="M625 178 L690 275"/><path d="M755 178 L690 275"/>
</g>
<g fill="#334155"><rect x="125" y="275" width="90" height="58" rx="9"/><rect x="385" y="275" width="90" height="58" rx="9"/><rect x="645" y="275" width="90" height="58" rx="9"/></g>
<g fill="white" font-family="sans-serif" font-size="19" font-weight="bold" text-anchor="middle"><text x="170" y="311">z0</text><text x="430" y="311">z1</text><text x="690" y="311">z2</text></g>
<text x="450" y="366" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#172033">Predictive quotient: identical future-query laws share one state</text>
<text x="450" y="394" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#475569">Registered lineage is retained separately as an exact sidecar</text>
</svg>
"""
OUT.write_text(svg, encoding="utf-8")
assert OUT.stat().st_size > 500
print(f"Wrote {OUT}")
