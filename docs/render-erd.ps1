# Make a clean ERD image from the Mermaid diagram source.
# Uses Mermaid CLI through npx; requires Node.js and network access on first run.
npx --yes @mermaid-js/mermaid-cli -i docs/erd.mmd -o docs/erd.png -b white
