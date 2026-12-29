import mermaid from "https://cdn.jsdelivr.net/npm/mermaid@11/dist/mermaid.esm.min.mjs";

const page = document.body.dataset.page;
document.querySelectorAll(".nav a").forEach((link) => {
  if (link.dataset.page === page) link.setAttribute("aria-current", "page");
});

const reveal = new IntersectionObserver(
  (entries) => {
    entries.forEach((entry) => {
      if (entry.isIntersecting) {
        entry.target.classList.add("in");
        reveal.unobserve(entry.target);
      }
    });
  },
  { threshold: 0.12 },
);
document.querySelectorAll(".reveal").forEach((el) => reveal.observe(el));

function dedent(text) {
  const lines = text.replace(/^\n/, "").replace(/\n\s*$/, "").split("\n");
  const pad = Math.min(
    ...lines.filter((l) => l.trim()).map((l) => l.match(/^\s*/)[0].length),
  );
  return lines.map((l) => l.slice(pad)).join("\n").trim();
}
document.querySelectorAll(".mermaid").forEach((node) => {
  node.textContent = dedent(node.textContent);
});

mermaid.initialize({
  startOnLoad: false,
  securityLevel: "strict",
  theme: "base",
  themeVariables: {
    fontFamily: '"Source Sans 3", "Segoe UI", sans-serif',
    fontSize: "15px",
    background: "#162825",
    primaryColor: "#1c332f",
    primaryTextColor: "#f3f0e8",
    primaryBorderColor: "#3d5a52",
    secondaryColor: "#213b36",
    tertiaryColor: "#122824",
    lineColor: "#a8b8b3",
    textColor: "#f3f0e8",
    clusterBkg: "#122824",
    clusterBorder: "#2f4a44",
    edgeLabelBackground: "#0f1c1a",
    titleColor: "#d4a24c",
  },
  flowchart: { curve: "basis", padding: 14, nodeSpacing: 42, rankSpacing: 52 },
});

if (document.querySelector(".mermaid")) {
  await mermaid.run({ querySelector: ".mermaid" });
}
